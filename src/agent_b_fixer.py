import difflib
import hashlib
import json
import os
import re
import sys
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import List, Optional

from dotenv import load_dotenv

DEFAULT_BASE_URL = "https://opencode.ai/zen/v1"
DEFAULT_MODEL = "opencode/big-pickle"
DEFAULT_BACKEND = "cli"
# Backend `cli` memanggil `opencode run`. Karena endpoint Zen gratis hanya
# boleh dipakai "dari dalam OpenCode" (agent kustom kena 403 FreeTierError),
# kita pakai agent bawaan `plan` yang read-only, lalu menjalankan proses di
# direktori scratch DI LUAR repo supaya model tak mungkin menyentuh berkas
# proyek. Prompt sudah memuat seluruh konteks, jadi tidak butuh akses berkas.
DEFAULT_AGENT = "plan"
ROOT_DIR = Path(__file__).resolve().parent.parent
ANSI_RE = re.compile(r"\x1b\[[0-9;]*m")


@dataclass
class FixResult:
    candidate: Optional[str]
    changed_lines: List[int] = field(default_factory=list)
    guard_ok: bool = False
    guard_violation: List[int] = field(default_factory=list)
    cached: bool = False
    raw_response: str = ""
    error: Optional[str] = None
    attempts: int = 0
    cache_key: str = ""


def build_messages(spec: str, code: str, suspects: List, trace_feedback: Optional[List[str]] = None, context: int = 5, guard_note: str = "") -> List[dict]:
    lines = code.splitlines()
    sus_lines = sorted({s.line if hasattr(s, "line") else int(s) for s in suspects})
    suspects_txt = []
    for s in suspects:
        ln = s.line if hasattr(s, "line") else int(s)
        reason = getattr(s, "reason", "")
        rule = getattr(s, "rule", "")
        conf = getattr(s, "confidence", 0.0)
        lo = max(1, ln - context)
        hi = min(len(lines), ln + context)
        snippet = "\n".join(f"{i:4d} | {lines[i-1]}" for i in range(lo, hi + 1))
        suspects_txt.append(f"- line {ln} (rule={rule}, confidence={conf:.2f}): {reason}\n{snippet}")
    suspect_set = ", ".join(str(x) for x in sus_lines)
    sys_msg = (
        "You are an expert Verilog repair engineer. "
        "Fix the buggy module using ONLY the suspect lines provided. "
        "Rules: (1) change ONLY the suspect lines, never touch other lines; "
        "(2) keep the module name, ports and interfaces exactly as given; "
        "(3) the suspect lines definitely contain the bug, so you MUST modify at "
        "least one of them - never return the file unchanged; "
        "(4) output the COMPLETE corrected file inside one ```verilog code block, nothing else."
    )
    user_parts = [
        "## Specification",
        spec.strip() or "(no specification provided)",
        "",
        f"## Current buggy code (module must stay named as-is)",
        "```verilog",
        code.rstrip(),
        "```",
        "",
        f"## Suspect lines (change ONLY these: {suspect_set})",
        "\n\n".join(suspects_txt),
    ]
    if trace_feedback:
        user_parts += ["", "## Simulator trace feedback (from previous validation)", "\n".join(trace_feedback[:10])]
    if guard_note:
        user_parts += ["", f"## IMPORTANT: {guard_note}"]
    user_parts += ["", "Return the complete corrected file in one ```verilog block."]
    return [
        {"role": "system", "content": sys_msg},
        {"role": "user", "content": "\n".join(user_parts)},
    ]


def parse_code(text: str) -> str:
    m = re.search(r"```(?:verilog|sv|systemverilog)?\s*\n(.*?)```", text, re.S | re.I)
    if m:
        return m.group(1).strip() + "\n"
    m = re.search(r"```\s*\n(.*?)```", text, re.S)
    if m:
        return m.group(1).strip() + "\n"
    if "module" in text:
        return text.strip() + "\n"
    return ""


def line_guard(original: str, candidate: str, suspect_lines: List[int], tol: int = 1):
    """Semua baris yang berubah wajib ada di `suspect_lines` (toleransi ±tol).

    Baris kosong di awal/akhir dan spasi ekor diabaikan: itu artefak blok
    ```...``` yang dipakai model untuk membungkus kode, bukan bagian dari
    perbaikan. Tanpa normalisasi ini, `.strip()` di `parse_code` membuat
    baris batas seolah "diubah" dan perbaikan yang benar ikut ditolak.
    """

    def _trim(lines: List[str]):
        norm = [l.rstrip() for l in lines]
        lead = 0
        while lead < len(norm) and norm[lead].strip() == "":
            lead += 1
        trail = len(norm)
        while trail > lead and norm[trail - 1].strip() == "":
            trail -= 1
        return lead, norm[lead:trail]

    o_lead, o_core = _trim(original.splitlines())
    _c_lead, c_core = _trim(candidate.splitlines())
    n = len(o_core)

    allowed = set()
    for ln in suspect_lines:
        base = ln - o_lead  # nomor baris pada `o_core` (1-based)
        for d in range(-tol, tol + 1):
            c = base + d
            if 1 <= c <= n:
                allowed.add(c)

    changed: List[int] = []
    violation: List[int] = []
    sm = difflib.SequenceMatcher(a=o_core, b=c_core, autojunk=False)
    for tag, i1, i2, _j1, _j2 in sm.get_opcodes():
        if tag == "equal":
            continue
        if tag in ("replace", "delete"):
            for k in range(i1, i2):
                cl = k + 1
                changed.append(cl)
                if cl not in allowed:
                    violation.append(cl)
        elif tag == "insert":
            # sisipan di antara baris core i1 dan i1+1
            near = {c for c in (i1, i1 + 1) if 1 <= c <= n} or {1}
            changed.extend(sorted(near))
            if not (near & allowed):
                violation.extend(sorted(near))

    changed = sorted({o_lead + c for c in changed})
    violation = sorted({o_lead + c for c in violation})
    return (len(violation) == 0), changed, violation


class Fixer:
    def __init__(self, results_dir: str = "results", model: Optional[str] = None, base_url: Optional[str] = None, temperature: float = 0.0, context: int = 5, max_retries: int = 1, backend: Optional[str] = None, agent: Optional[str] = None):
        load_dotenv()
        self.api_key = os.environ.get("ZEN_API_KEY", "")
        self.base_url = (base_url or os.environ.get("ZEN_BASE_URL") or DEFAULT_BASE_URL).rstrip("/")
        self.model = model or os.environ.get("FIXER_MODEL") or os.environ.get("ZEN_MODEL") or DEFAULT_MODEL
        self.backend = (backend or os.environ.get("FIXER_BACKEND") or DEFAULT_BACKEND).lower()
        self.agent = (agent or os.environ.get("FIXER_AGENT") or DEFAULT_AGENT).strip()
        self.temperature = temperature
        self.context = context
        self.max_retries = max_retries
        self.results_dir = Path(results_dir)
        self.results_dir.mkdir(parents=True, exist_ok=True)

    def _cache_key(self, messages: List[dict]) -> str:
        blob = json.dumps({"backend": self.backend, "agent": self.agent, "model": self.model, "t": self.temperature, "messages": messages}, sort_keys=True, ensure_ascii=False)
        return hashlib.sha256(blob.encode("utf-8")).hexdigest()[:16]

    def _cache_load(self, key: str) -> Optional[dict]:
        p = self.results_dir / f"fix_{key}.json"
        if p.exists():
            try:
                return json.loads(p.read_text(encoding="utf-8"))
            except Exception:
                return None
        return None

    def _cache_save(self, key: str, payload: dict):
        p = self.results_dir / f"fix_{key}.json"
        p.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")

    def _call_api(self, messages: List[dict]) -> str:
        if self.backend == "cli":
            return self._call_cli(messages)
        return self._call_http(messages)

    def _call_cli(self, messages: List[dict]) -> str:
        import shutil
        import subprocess
        parts = []
        for m in messages:
            role = m.get("role", "user")
            content = m.get("content", "")
            parts.append(f"[{role}]\n{content}")
        prompt = "\n\n".join(parts)
        exe = shutil.which("opencode")
        if not exe:
            raise RuntimeError("opencode CLI not found on PATH")
        cmd = [exe, "run", "--format", "json", "-m", self.model]
        if self.agent:
            cmd += ["--agent", self.agent]
        if exe.lower().endswith((".cmd", ".bat")):
            cmd = ["cmd", "/c"] + cmd
        env = {k: v for k, v in os.environ.items() if not k.startswith("OPENCODE")}
        # Jalankan di direktori kosong DI LUAR repo: seluruh konteks sudah ada
        # di prompt, jadi agent tidak perlu (dan tidak boleh) menyentuh repo.
        import tempfile
        scratch = Path(tempfile.gettempdir()) / "verifix_cli_scratch"
        scratch.mkdir(parents=True, exist_ok=True)
        try:
            cp = subprocess.run(
                cmd,
                input=prompt,
                capture_output=True, text=True, encoding="utf-8", errors="ignore",
                timeout=300, cwd=str(scratch), env=env,
            )
        except subprocess.TimeoutExpired:
            raise RuntimeError("opencode run timed out (300s)")
        out = ANSI_RE.sub("", cp.stdout or "")
        texts, usage, session_id = [], None, None
        for line in out.splitlines():
            line = line.strip()
            if not line or not line.startswith("{"):
                continue
            try:
                ev = json.loads(line)
            except Exception:
                continue
            if session_id is None and ev.get("type") == "step_start":
                session_id = (ev.get("sessionID") or "").strip() or None
            if ev.get("type") == "text":
                texts.append(ev.get("part", {}).get("text", ""))
            elif ev.get("type") == "step_finish":
                tok = ev.get("part", {}).get("tokens") or {}
                usage = {"prompt_tokens": tok.get("input"), "completion_tokens": tok.get("output")}
        if usage:
            self._last_usage = usage
        text = "\n".join(t for t in texts if t).strip()
        # Auto-cleanup: hapus session `opencode run` yang baru dibuat supaya
        # riwayat OpenCode tidak menumpuk session Agent B. Dipanggil SETELAH
        # semua teks respons selesai dibaca (jangan dijalankan lebih awal).
        if session_id:
            self._cli_delete_session(exe, session_id)
        if not text:
            err = (cp.stderr or "")[-500:]
            raise RuntimeError(f"opencode run returned no text (rc={cp.returncode}): {err}")
        return text

    def _cli_delete_session(self, exe: str, session_id: str) -> None:
        """Hapus session yang dibuat `opencode run` (auto-cleanup, best-effort).

        Semua kegagalan diabaikan; metodh ini hanya dipanggil setelah respons
        selesai dibaca. Tambahan: bila proses di-timed-out (300 s) session
        mungkin tertinggal — kasus langka dan tidak berbahaya.
        """
        import subprocess
        if not session_id:
            return
        cmd = [exe, "session", "delete", session_id]
        if exe.lower().endswith((".cmd", ".bat")):
            cmd = ["cmd", "/c"] + cmd
        try:
            subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8",
                           errors="ignore", timeout=30)
        except Exception:
            pass

    def _call_http(self, messages: List[dict]) -> str:
        if not self.api_key:
            raise RuntimeError("ZEN_API_KEY not set (check .env)")
        from openai import OpenAI
        client = OpenAI(api_key=self.api_key, base_url=self.base_url, timeout=120.0)
        resp = client.chat.completions.create(model=self.model, messages=messages, temperature=self.temperature)
        content = resp.choices[0].message.content or ""
        usage = None
        try:
            usage = {"prompt_tokens": resp.usage.prompt_tokens, "completion_tokens": resp.usage.completion_tokens}
        except Exception:
            pass
        self._last_usage = usage
        return content

    def fix(self, code: str, suspects: List, spec: str = "", trace_feedback: Optional[List[str]] = None) -> FixResult:
        sus_lines = sorted({s.line if hasattr(s, "line") else int(s) for s in suspects})
        messages = build_messages(spec, code, suspects, trace_feedback, context=self.context)
        key = self._cache_key(messages)

        cached = self._cache_load(key)
        if cached is not None:
            candidate = parse_code(cached.get("response", ""))
            if candidate:
                ok, changed, viol = line_guard(code, candidate, sus_lines)
                return FixResult(candidate=candidate, changed_lines=changed, guard_ok=ok, guard_violation=viol, cached=True, raw_response=cached.get("response", ""), cache_key=key, attempts=0)
            self._cache_save(key, {**cached, "parse_failed": True})

        self._last_usage = None
        last_text = ""
        guard_violation: List[int] = []
        error = "line guard rejected all attempts"
        for attempt in range(1, self.max_retries + 2):
            try:
                text = self._call_api(messages)
            except Exception as e:
                return FixResult(candidate=None, guard_ok=False, error=str(e), attempts=attempt, cache_key=key)
            last_text = text
            candidate = parse_code(text)
            if not candidate:
                error = "no valid Verilog code in response"
                if attempt <= self.max_retries:
                    messages = messages + [{"role": "assistant", "content": text}, {"role": "user", "content": "Your reply contained no valid Verilog code. Return the COMPLETE corrected file inside one ```verilog code block."}]
                continue
            ok, changed, viol = line_guard(code, candidate, sus_lines)
            if ok and changed:
                self._cache_save(key, {
                    "key": key, "backend": self.backend, "agent": self.agent,
                    "model": self.model, "temperature": self.temperature,
                    "timestamp": time.strftime("%Y-%m-%dT%H:%M:%S"),
                    "messages": messages,
                    "prompt_chars": sum(len(m["content"]) for m in messages),
                    "response": text, "usage": self._last_usage,
                })
                return FixResult(candidate=candidate, changed_lines=changed, guard_ok=True, guard_violation=[], cached=False, raw_response=text, attempts=attempt, cache_key=key)
            if ok and not changed:
                # Model mengembalikan berkas tanpa perubahan apa pun (no-op):
                # bug pasti masih ada, jadi ini bukan perbaikan yang sah.
                error = "model returned the file unchanged (no-op)"
                if attempt <= self.max_retries:
                    messages = messages + [
                        {"role": "assistant", "content": text},
                        {"role": "user", "content": f"You returned the file UNCHANGED, but the suspect lines {sus_lines} contain the bug. Modify at least one suspect line and return the complete corrected file."},
                    ]
                continue
            guard_violation = viol
            error = f"line guard rejected changes outside suspects: {viol}"
            if attempt <= self.max_retries:
                messages = messages + [
                    {"role": "assistant", "content": text},
                    {"role": "user", "content": f"REJECTED: you modified lines {viol} which are OUTSIDE the suspect lines {sus_lines}. Return the complete file changing ONLY the suspect lines."},
                ]
        return FixResult(candidate=None, guard_ok=False, guard_violation=guard_violation, raw_response=last_text, error=error, attempts=self.max_retries + 1, cache_key=key)


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("--file", required=True)
    ap.add_argument("--suspects", required=True, help="comma separated line numbers, e.g. 8,10")
    ap.add_argument("--spec", default="")
    ap.add_argument("--out", default="")
    args = ap.parse_args()
    code = Path(args.file).read_text(encoding="utf-8", errors="ignore")
    slines = [int(x) for x in args.suspects.split(",") if x.strip()]
    f = Fixer()
    r = f.fix(code, slines, spec=args.spec)
    print(f"guard_ok={r.guard_ok} cached={r.cached} attempts={r.attempts} changed={r.changed_lines} viol={r.guard_violation} err={r.error}")
    if r.candidate and args.out:
        Path(args.out).write_text(r.candidate, encoding="utf-8")
    elif r.candidate:
        print(r.candidate)


if __name__ == "__main__":
    main()
