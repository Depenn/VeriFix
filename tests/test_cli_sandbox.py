"""cli_sandbox path: big-pickle through opencode without access to the answer key or the internet."""

import json
import subprocess
from pathlib import Path

import pytest

import src.agent_b_fixer as ab
from src.agent_b_fixer import Fixer, build_messages

CODE = "module m(input a, output b);\n  assign b = ~a;\nendmodule\n"
FIXED = "module m(input a, output b);\n  assign b = a;\nendmodule\n"
ANSWER = f"```verilog\n{FIXED}```"


def events(*items):
    return "\n".join(json.dumps(i) for i in items)


def text_event(text=ANSWER):
    return {"type": "text", "part": {"text": text}}


def tool_event(tool, status="completed", path="x"):
    return {"type": "tool_use", "part": {"tool": tool, "state": {"status": status, "input": {"path": path}}}}


class FakeRun:
    def __init__(self, stdout="", raises=None):
        self.stdout, self.raises = stdout, raises
        self.calls = []

    def __call__(self, cmd, stdin_text, timeout, cwd=None, env=None):
        config = json.loads((Path(cwd) / "opencode.json").read_text(encoding="utf-8"))
        self.calls.append({"cmd": cmd, "cwd": cwd, "env": env, "config": config, "files": sorted(p.name for p in Path(cwd).iterdir())})
        if self.raises:
            raise self.raises
        return subprocess.CompletedProcess(cmd, 0, self.stdout, "")


@pytest.fixture
def fixer(tmp_path, monkeypatch):
    for k in ("FIXER_BACKEND", "FIXER_MODEL", "ZEN_MODEL", "FIXER_AGENT"):
        monkeypatch.delenv(k, raising=False)
    monkeypatch.setattr(ab, "load_dotenv", lambda: None)
    monkeypatch.setattr(ab.shutil, "which", lambda _: "opencode")
    monkeypatch.setattr(Fixer, "_cli_delete_session", lambda *a: pytest.fail("session must not be deleted"))
    return Fixer(results_dir=str(tmp_path / "out"))


def use(monkeypatch, stdout="", raises=None):
    fake = FakeRun(stdout, raises)
    monkeypatch.setattr(ab, "run_with_hard_timeout", fake)
    return fake


def test_default_is_big_pickle_in_sandbox(fixer):
    assert fixer.backend == "cli_sandbox"
    assert fixer.model == "opencode/big-pickle"
    assert fixer.agent == "plan"


def test_call_runs_standalone_in_empty_folder_outside_repo(fixer, monkeypatch):
    monkeypatch.setenv("PWD", str(ab.ROOT_DIR))
    monkeypatch.setenv("OPENCODE_X", "1")
    fake = use(monkeypatch, events(text_event()))
    assert fixer.fix(CODE, [2]).guard_ok
    call = fake.calls[0]
    assert "--standalone" in call["cmd"]
    assert call["files"] == ["opencode.json"]
    assert ab.ROOT_DIR not in Path(call["cwd"]).resolve().parents
    assert "PWD" not in call["env"] and "OPENCODE_X" not in call["env"]
    assert not Path(call["cwd"]).exists()


def test_config_denies_every_way_out(fixer, monkeypatch):
    fake = use(monkeypatch, events(text_event()))
    fixer.fix(CODE, [2])
    denied = fake.calls[0]["config"]["agent"]["plan"]["permission"]
    for name in ("shell", "bash", "execute", "webfetch", "websearch", "codesearch", "task", "skill", "external_directory"):
        assert denied[name] == "deny"
    assert not set(denied) & ab.SANDBOX_ALLOWED_TOOLS


@pytest.mark.parametrize("tool", ["execute", "webfetch", "shell", "new_tool"])
def test_answer_rejected_when_forbidden_tool_ran(fixer, monkeypatch, tool):
    use(monkeypatch, events(tool_event(tool), text_event()))
    r = fixer.fix(CODE, [2])
    assert r.candidate is None and r.infra_error
    assert "sandbox violation" in r.error
    assert not list(fixer.results_dir.glob("fix_*.json"))


def test_denied_tool_attempt_is_logged_but_answer_kept(fixer, monkeypatch):
    use(monkeypatch, events({"type": "step_start", "sessionID": "ses_1"}, tool_event("read", "error", "../answer_key.sv"), text_event()))
    r = fixer.fix(CODE, [2])
    assert r.guard_ok
    log = [json.loads(l) for l in (fixer.results_dir / "sandbox_tools.jsonl").read_text(encoding="utf-8").splitlines()]
    assert log == [{"session": "ses_1", "tool": "read", "status": "error", "input": {"path": "../answer_key.sv"}}]
    record = json.loads(next(fixer.results_dir.glob("fix_*.json")).read_text(encoding="utf-8"))
    assert record["backend"] == "cli_sandbox" and record["agent"] == "plan"
    assert record["tool_calls"] == 1 and record["session_id"] == "ses_1"


def test_service_error_message_reaches_the_caller(fixer, monkeypatch):
    use(monkeypatch, events({"type": "error", "error": {"message": "Free usage limit reached."}}))
    r = fixer.fix(CODE, [2])
    assert r.infra_error and "Free usage limit reached." in r.error


def test_timeout_removes_folder_and_is_marked_as_timeout(fixer, monkeypatch):
    fake = use(monkeypatch, raises=subprocess.TimeoutExpired("opencode", 300))
    r = fixer.fix(CODE, [2])
    assert r.timed_out and not Path(fake.calls[0]["cwd"]).exists()


def test_old_records_are_not_replayed_in_sandbox(tmp_path):
    msgs = build_messages("spec", CODE, [2])
    old = Fixer(results_dir=str(tmp_path), backend="cli")._cache_key(msgs)
    assert Fixer(results_dir=str(tmp_path), backend="cli_sandbox")._cache_key(msgs) != old
