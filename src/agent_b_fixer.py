import difflib
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import threading
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import List, Optional

from dotenv import load_dotenv

DEFAULT_BASE_URL = "https://opencode.ai/zen/v1"
DEFAULT_MODEL = "opencode/big-pickle"
DEFAULT_BACKEND = "cli_sandbox"
# The free Zen model may only be used "from inside OpenCode" (custom agents get
# 403 FreeTierError), so both `opencode run` paths use the built-in `plan` agent.
# - `cli_sandbox`: dangerous tools are closed via config in an empty folder per call.
# - `cli`: no restrictions. The model can read answer keys and access the internet
#   (VERIFIX-FACTS.md 6d). Only for replaying old recordings, not new runs.
DEFAULT_AGENT = "plan"
# Closing ALL tools makes the free service answer 429 FreeUsageLimitError even
# when quota remains (7 Nov), so read/grep/glob stay available, but they only see
# an empty folder because external_directory is denied.
SANDBOX_DENIED = (
    "shell", "bash", "execute", "webfetch", "websearch", "codesearch", "task", "skill",
    "question", "external_directory", "edit", "write", "worktree", "session", "lsp",
)
SANDBOX_ALLOWED_TOOLS = frozenset({"read", "grep", "glob"})
CLI_TIMEOUT = 300  # seconds, per model call
HTTP_TIMEOUT = CLI_TIMEOUT  # same limit for both paths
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
    # True if the AI call produced no reply (timeout, quota, no text).
    # The orchestrator handles it separately from a wrong answer.
    infra_error: bool = False
    # True if the cause was a timeout. A timeout does not necessarily mean the
    # service is down: in the GATE 2 stress run every timeout happened when the
    # bug line was not in the suspect list, while the service still answered
    # other pairs.
    timed_out: bool = False


class ModelTimeout(RuntimeError):
    """The model did not reply within one call's time limit."""


def make_sandbox_dir() -> Path:
    """New folder outside the repo, containing only the permission config for one call."""
    folder = Path(tempfile.mkdtemp(prefix="verifix_sandbox_"))
    config = {
        "$schema": "https://opencode.ai/config.json",
        "agent": {DEFAULT_AGENT: {"permission": {name: "deny" for name in SANDBOX_DENIED}}},
    }
    (folder / "opencode.json").write_text(json.dumps(config, indent=2), encoding="utf-8")
    return folder


# A list longer than this = escalation. Per-line snippets are replaced by one
# numbered listing so the prompt does not balloon (78 lines x 11 snippet lines).
MAX_SNIPPET_SUSPECTS = 10


def build_messages(spec: str, code: str, suspects: List, trace_feedback: Optional[List[str]] = None, context: int = 5, guard_note: str = "", history: Optional[List[str]] = None, neutral: bool = False) -> List[dict]:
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
    numbered = "\n".join(f"{i:4d} | {l}" for i, l in enumerate(lines, 1))
    if neutral:
        # Mode without Agent A (phase 9): same format for every module length, with
        # no rules, score, or hint that a narrower list ever existed.
        suspects_txt = [f"The bug may be on any of these lines. Numbered listing of the current code:\n{numbered}"]
    elif len(suspects) > MAX_SNIPPET_SUSPECTS:
        suspects_txt = [
            "A narrower suspect list did not lead to a fix, so the bug may be on any of these lines. "
            f"Numbered listing of the current code:\n{numbered}"
        ]
    suspect_set = ", ".join(str(x) for x in sus_lines)
    sys_msg = (
        "You are an expert Verilog repair engineer. "
        "Fix the buggy module using ONLY the suspect lines provided. "
        "Rules: (1) change ONLY the suspect lines, never touch other lines; "
        "(2) keep the module name, ports and interfaces exactly as given; "
        "(3) the suspect lines definitely contain the bug, so you MUST modify at "
        "least one of them - never return the file unchanged; "
        "(4) fix the bug by editing tokens/expressions INSIDE the existing suspect lines: "
        "do not add or delete lines, and do not add new statements (no extra ';', if, begin, assign, ...) to a line; "
        "(5) output the COMPLETE corrected file inside one ```verilog code block, nothing else."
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
    if history:
        # Attempts already rejected by the orchestrator on the SAME code. Besides
        # informing the model, this section makes the prompt (and replay cache
        # key) different on every iteration, so failed answers are not replayed
        # from the cache.
        user_parts += ["", "## Previous attempts on this code that did NOT fix the bug (do not repeat them)"]
        user_parts += [f"{k}. {h}" for k, h in enumerate(history, 1)]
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


# Keywords that start/end a statement or block. Their count per line must not
# increase (see `_profile`).
_STMT_KW = re.compile(r"\b(if|else|case|casez|casex|endcase|for|while|repeat|forever|begin|end|assign|always|always_ff|always_comb|always_latch|initial|fork|join)\b")


# Maximum token growth per line. The 737-pair answer keys: max +2; valid AI
# patches in GATE 2: max +2, enough room for `~( )` negation (+3). Neutralization
# tricks: Prob069 +5 and +13 (`1'b1 ? ... :` turns the bug line into dead code),
# Prob144 +176. This rule does not close every trick (a syntax guard cannot), so
# the analysis also records whether a patch touches the bug line.
MAX_LINE_TOKEN_GROWTH = 3
_TOKEN = re.compile(r"\d*'[sS]?[a-zA-Z][0-9a-fA-FxXzZ_]+|[A-Za-z_$][\w$]*|\d+|<=|>=|==|!=|&&|\|\||<<|>>|\S")


def _code_only(line: str) -> str:
    s = re.sub(r'"(?:\\.|[^"\\])*"', '""', line)
    s = re.sub(r"/\*.*?\*/", " ", s)
    return s.split("//", 1)[0]


def _token_count(line: str) -> int:
    return len(_TOKEN.findall(_code_only(line)))


def _profile(line: str) -> tuple:
    """(number of ';' outside parentheses, number of statement keywords) in one line.

    Comments and strings are ignored. A ';' inside parentheses (a `for (...;...;...)`
    header) is not counted because it is not a separate statement.
    """
    s = _code_only(line)
    depth = semis = 0
    for ch in s:
        if ch in "([{":
            depth += 1
        elif ch in ")]}":
            depth = max(0, depth - 1)
        elif ch == ";" and depth == 0:
            semis += 1
    return semis, len(_STMT_KW.findall(s))


def guard_check(original: str, candidate: str, suspect_lines: List[int], tol: int = 1):
    """Full line-guard check. Returns (changed, outside, structural).

    changed    : original line numbers that changed
    outside    : changed lines outside `suspect_lines` (tolerance ±tol)
    structural : [(line, reason)] changes that ADD/REMOVE code:
                 a new code line is inserted, a code line is deleted, or one line
                 gets an extra statement/keyword.

    The structural rule was added on 5 Nov 2026. Before that, the model could
    pass by cramming a correct statement onto a suspect line to neutralize a bug
    line OUTSIDE the list (Prob144: `begin q[..] <= ...; if (i==0)`). Every bug
    in the dataset is a one-token mutation, so a valid fix only needs to change
    the contents of an existing line.

    Blank lines (including at the start/end of the file, artifacts of ```...```
    blocks) and trailing whitespace are ignored.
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
        base = ln - o_lead  # line number in `o_core` (1-based)
        for d in range(-tol, tol + 1):
            c = base + d
            if 1 <= c <= n:
                allowed.add(c)

    changed: List[int] = []
    outside: List[int] = []
    structural: List[tuple] = []

    def mark(cl: int):
        changed.append(cl)
        if cl not in allowed:
            outside.append(cl)

    sm = difflib.SequenceMatcher(a=o_core, b=c_core, autojunk=False)
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == "equal":
            continue
        # blank lines do not count as code
        old = [(k + 1, o_core[k]) for k in range(i1, i2) if o_core[k].strip()]
        new = [c_core[k] for k in range(j1, j2) if c_core[k].strip()]
        if len(new) > len(old):
            near = old[-1][0] if old else (i1 if i1 >= 1 else 1)
            mark(near)
            structural.append((near, f"adds {len(new) - len(old)} new line(s) of code"))
        elif len(new) < len(old):
            for cl, _ in old[len(new):]:
                mark(cl)
                structural.append((cl, "deletes a line of code"))
        for (cl, o), c in zip(old, new):
            if o.strip() == c.strip():
                continue
            mark(cl)
            po, pc = _profile(o), _profile(c)
            if pc[0] > po[0] or pc[1] > po[1]:
                structural.append((cl, "adds a new statement on this line"))
            elif _token_count(c) - _token_count(o) > MAX_LINE_TOKEN_GROWTH:
                structural.append((cl, "adds too much new logic on this line; fix the wrong token instead of bypassing other lines"))

    shift = lambda xs: sorted({o_lead + c for c in xs})  # noqa: E731
    return shift(changed), shift(outside), sorted({(o_lead + c, r) for c, r in structural})


def line_guard(original: str, candidate: str, suspect_lines: List[int], tol: int = 1):
    """(ok, changed, violation). Rejected if a changed line is outside
    `suspect_lines` (±tol) OR there is a structural violation (`guard_check`)."""
    changed, outside, structural = guard_check(original, candidate, suspect_lines, tol)
    violation = sorted(set(outside) | {c for c, _ in structural})
    return (len(violation) == 0), changed, violation


def run_with_hard_timeout(cmd: List[str], stdin_text: str, timeout: float, cwd: Optional[str] = None, env: Optional[dict] = None) -> subprocess.CompletedProcess:
    """Like subprocess.run(timeout=...), but with a truly hard time limit.

    `subprocess.run` only kills the direct process (`cmd /c`), then waits for the
    pipe to close. The `node` process underneath still holds the pipe, so the
    caller keeps waiting until `node` finishes (GATE 2, Prob093: 300 s limit,
    actually 524.8 s), and can wait forever if `node` never finishes. Therefore
    the whole process tree is killed.
    """
    proc = subprocess.Popen(
        cmd, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
        text=True, encoding="utf-8", errors="ignore", cwd=cwd, env=env,
    )
    try:
        stdout, stderr = proc.communicate(stdin_text, timeout=timeout)
    except subprocess.TimeoutExpired:
        if os.name == "nt":
            subprocess.run(["taskkill", "/F", "/T", "/PID", str(proc.pid)], capture_output=True)
        proc.kill()
        try:
            proc.communicate(timeout=5)
        except subprocess.TimeoutExpired:
            pass  # a process that escapes taskkill must not hold up the batch
        raise
    return subprocess.CompletedProcess(cmd, proc.returncode, stdout, stderr)


def run_with_deadline(fn, timeout: float):
    """Run `fn()` with a TOTAL time limit; past the limit -> TimeoutError.

    SDK/httpx timeouts only bound the gap between bytes, so a server that keeps
    sending keep-alives can hold a call past the limit. A thread that exceeds the
    limit is abandoned (daemon) and does not hold up the batch.
    """
    box = {}

    def target():
        try:
            box["value"] = fn()
        except BaseException as e:  # re-raised to the caller below
            box["error"] = e

    t = threading.Thread(target=target, daemon=True)
    t.start()
    t.join(timeout)
    if t.is_alive():
        raise TimeoutError(f"no complete response within {timeout}s")
    if "error" in box:
        raise box["error"]
    return box["value"]


class Fixer:
    def __init__(self, results_dir: str = "results", model: Optional[str] = None, base_url: Optional[str] = None, temperature: float = 0.0, context: int = 5, max_retries: int = 1, backend: Optional[str] = None, agent: Optional[str] = None, neutral_suspects: bool = False):
        load_dotenv()
        self.neutral_suspects = neutral_suspects
        self.base_url = (base_url or os.environ.get("ZEN_BASE_URL") or DEFAULT_BASE_URL).rstrip("/")
        # The Zen key in .env may only be sent to the Zen server. Other servers
        # (DGX, OpenRouter) use FIXER_API_KEY.
        zen_key = os.environ.get("ZEN_API_KEY", "") if self.base_url == DEFAULT_BASE_URL else ""
        self.api_key = os.environ.get("FIXER_API_KEY") or zen_key
        seed = os.environ.get("FIXER_SEED", "").strip()
        self.seed = int(seed) if seed else None
        self.provider = os.environ.get("FIXER_PROVIDER", "").strip() or None
        # e.g. "none" to disable thinking on Ollama. Empty = model default.
        self.reasoning_effort = os.environ.get("FIXER_REASONING_EFFORT", "").strip() or None
        self._last_usage = None
        self._last_meta = {}
        self.model = model or os.environ.get("FIXER_MODEL") or os.environ.get("ZEN_MODEL") or DEFAULT_MODEL
        self.backend = (backend or os.environ.get("FIXER_BACKEND") or DEFAULT_BACKEND).lower()
        self.agent = (agent or os.environ.get("FIXER_AGENT") or DEFAULT_AGENT).strip()
        self.temperature = temperature
        self.context = context
        self.max_retries = max_retries
        self.results_dir = Path(results_dir)
        self.results_dir.mkdir(parents=True, exist_ok=True)

    def _cache_key(self, messages: List[dict]) -> str:
        identity = {"backend": self.backend, "agent": self.agent, "model": self.model, "t": self.temperature, "messages": messages}
        if self.backend == "http":  # the cli path key must not change
            identity.update(seed=self.seed, provider=self.provider)
            if self.reasoning_effort:  # only when set, so old cache keys stay valid
                identity["reasoning_effort"] = self.reasoning_effort
        blob = json.dumps(identity, sort_keys=True, ensure_ascii=False)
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
        if self.backend in ("cli", "cli_sandbox"):
            return self._call_cli(messages)
        return self._call_http(messages)

    def _call_cli(self, messages: List[dict]) -> str:
        sandboxed = self.backend == "cli_sandbox"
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
        if sandboxed:
            # No background service: killing the process on timeout also ends its session.
            cmd.append("--standalone")
        if self.agent:
            cmd += ["--agent", self.agent]
        if exe.lower().endswith((".cmd", ".bat")):
            cmd = ["cmd", "/c"] + cmd
        env = {k: v for k, v in os.environ.items() if not k.startswith("OPENCODE")}
        if sandboxed:
            # opencode prefers PWD over the process cwd, so a PWD pointing at the repo
            # makes the session run in the repo.
            env.pop("PWD", None)
            env.pop("OLDPWD", None)
            scratch = make_sandbox_dir()
        else:
            scratch = Path(tempfile.gettempdir()) / "verifix_cli_scratch"
            scratch.mkdir(parents=True, exist_ok=True)
        try:
            cp = run_with_hard_timeout(cmd, prompt, CLI_TIMEOUT, cwd=str(scratch), env=env)
        except subprocess.TimeoutExpired:
            raise ModelTimeout(f"opencode run timed out ({CLI_TIMEOUT}s)")
        finally:
            if sandboxed:
                shutil.rmtree(scratch, ignore_errors=True)
        out = ANSI_RE.sub("", cp.stdout or "")
        texts, usage, session_id, tools, service_error = [], None, None, [], ""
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
            elif ev.get("type") == "tool_use":
                part = ev.get("part") or {}
                state = part.get("state") or {}
                tools.append({"tool": part.get("tool"), "status": state.get("status"), "input": state.get("input")})
            elif ev.get("type") == "error":
                service_error = str((ev.get("error") or {}).get("message") or "")
        if usage:
            self._last_usage = usage
        text = "\n".join(t for t in texts if t).strip()
        if sandboxed:
            if tools:
                with (self.results_dir / "sandbox_tools.jsonl").open("a", encoding="utf-8") as log:
                    for t in tools:
                        log.write(json.dumps({"session": session_id, **t}, ensure_ascii=False) + "\n")
            self._last_meta = {"session_id": session_id, "tool_calls": len(tools)}
            escaped = sorted({str(t["tool"]) for t in tools if t["status"] == "completed" and t["tool"] not in SANDBOX_ALLOWED_TOOLS})
            if escaped:
                raise RuntimeError(f"sandbox violation: tool {escaped} ran in session {session_id}")
        # Auto-cleanup: delete the newly created `opencode run` session so the
        # OpenCode history does not pile up Agent B sessions. Called AFTER all
        # response text has been read (do not run it earlier).
        if session_id and not sandboxed:  # cli_sandbox sessions are kept as audit evidence
            self._cli_delete_session(exe, session_id)
        if not text:
            err = service_error or (cp.stderr or "")[-500:]
            raise RuntimeError(f"opencode run returned no text (rc={cp.returncode}): {err}")
        return text

    def _cli_delete_session(self, exe: str, session_id: str) -> None:
        """Delete a session created by `opencode run` (auto-cleanup, best-effort).

        All failures are ignored; this method is only called after the response
        has been read. Note: if the process times out (300 s) the session may be
        left behind — a rare and harmless case.
        """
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
            raise RuntimeError(f"no API key for {self.base_url}: set FIXER_API_KEY (ZEN_API_KEY is only sent to the Zen server)")
        from openai import APITimeoutError, OpenAI
        # max_retries=0: silent SDK retries do not count toward the 15-call limit.
        client = OpenAI(api_key=self.api_key, base_url=self.base_url, timeout=HTTP_TIMEOUT, max_retries=0)
        request = {"model": self.model, "messages": messages, "temperature": self.temperature}
        if self.seed is not None:
            request["seed"] = self.seed
        if self.reasoning_effort:
            request["reasoning_effort"] = self.reasoning_effort
        if self.provider:
            # OpenRouter only: a single provider, no automatic failover.
            request["extra_body"] = {"provider": {"only": [self.provider], "allow_fallbacks": False, "require_parameters": True}}
        try:
            resp = run_with_deadline(lambda: client.chat.completions.create(**request), HTTP_TIMEOUT)
        except (TimeoutError, APITimeoutError) as e:
            try:
                client.close()
            except Exception:
                pass
            raise ModelTimeout(f"model server timed out ({HTTP_TIMEOUT}s)") from e
        choices = getattr(resp, "choices", None)
        if not choices:
            raise RuntimeError("model server returned no choices")
        content = choices[0].message.content or ""
        finish_reason = choices[0].finish_reason
        # No text = no answer to grade, so this is a service failure (can be
        # resumed), not a wrong answer (FAIL must not be retried).
        if not content.strip():
            raise RuntimeError(f"model server returned empty content (finish_reason={finish_reason})")
        usage = None
        try:
            usage = {"prompt_tokens": resp.usage.prompt_tokens, "completion_tokens": resp.usage.completion_tokens}
        except Exception:
            pass
        self._last_usage = usage
        self._last_meta = {
            "base_url": self.base_url, "seed": self.seed, "provider": self.provider,
            "reasoning_effort": self.reasoning_effort,
            "served_model": getattr(resp, "model", None),
            "served_provider": getattr(resp, "provider", None),
            "system_fingerprint": getattr(resp, "system_fingerprint", None),
            "finish_reason": finish_reason,
        }
        return content

    def fix(self, code: str, suspects: List, spec: str = "", trace_feedback: Optional[List[str]] = None, history: Optional[List[str]] = None) -> FixResult:
        sus_lines = sorted({s.line if hasattr(s, "line") else int(s) for s in suspects})
        messages = build_messages(spec, code, suspects, trace_feedback, context=self.context, history=history, neutral=self.neutral_suspects)
        key = self._cache_key(messages)

        cached = self._cache_load(key)
        if cached is not None:
            candidate = parse_code(cached.get("response", ""))
            if candidate:
                ok, changed, viol = line_guard(code, candidate, sus_lines)
                if ok and changed:
                    return FixResult(candidate=candidate, changed_lines=changed, guard_ok=True, guard_violation=[], cached=True, raw_response=cached.get("response", ""), cache_key=key, attempts=0)
                # An old recording that does not pass the current guard (e.g. made
                # before the 5 Nov structural rule) must not be used: call the
                # model again (the recording is overwritten if the new answer passes).
            else:
                self._cache_save(key, {**cached, "parse_failed": True})

        self._last_usage = None
        self._last_meta = {}
        last_text = ""
        guard_violation: List[int] = []
        error = "line guard rejected all attempts"
        for attempt in range(1, self.max_retries + 2):
            try:
                text = self._call_api(messages)
            except Exception as e:
                return FixResult(candidate=None, guard_ok=False, error=str(e), attempts=attempt, cache_key=key, infra_error=True, timed_out=isinstance(e, ModelTimeout))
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
                    "key": key, "backend": self.backend,
                    "agent": self.agent if self.backend != "http" else None,
                    "model": self.model, "temperature": self.temperature,
                    "timestamp": time.strftime("%Y-%m-%dT%H:%M:%S"),
                    "messages": messages,
                    "prompt_chars": sum(len(m["content"]) for m in messages),
                    "response": text, "usage": self._last_usage,
                    **self._last_meta,
                })
                return FixResult(candidate=candidate, changed_lines=changed, guard_ok=True, guard_violation=[], cached=False, raw_response=text, attempts=attempt, cache_key=key)
            if ok and not changed:
                # The model returned the file without any change (no-op): the bug
                # is certainly still there, so this is not a valid fix.
                error = "model returned the file unchanged (no-op)"
                if attempt <= self.max_retries:
                    messages = messages + [
                        {"role": "assistant", "content": text},
                        {"role": "user", "content": f"You returned the file UNCHANGED, but the suspect lines {sus_lines} contain the bug. Modify at least one suspect line and return the complete corrected file."},
                    ]
                continue
            guard_violation = viol
            _ch, outside, structural = guard_check(code, candidate, sus_lines)
            problems = []
            if outside:
                problems.append(f"you modified lines {outside} which are OUTSIDE the suspect lines {sus_lines}")
            if structural:
                problems.append("; ".join(f"line {c}: {r}" for c, r in structural))
            error = "line guard rejected: " + " | ".join(problems)
            if attempt <= self.max_retries:
                messages = messages + [
                    {"role": "assistant", "content": text},
                    {"role": "user", "content": "REJECTED: " + "; ".join(problems) + ". Return the complete file, changing ONLY tokens inside the suspect lines, without adding or deleting lines or statements."},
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
