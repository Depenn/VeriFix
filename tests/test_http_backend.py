"""Regression for Agent B's `http` path, using a local fake server (no AI, no cost).

The fake server replies according to a script, so what is tested is how our code records
each event: a service disruption must not be recorded as a wrong answer, because
FAIL must not be retried while a service disruption may be `--resume`d.
"""

from __future__ import annotations

import hashlib
import json
import shutil
import sys
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

import src.agent_b_fixer as fixer_mod  # noqa: E402
from src.agent_b_fixer import Fixer, build_messages  # noqa: E402
from src.orchestrator import Orchestrator  # noqa: E402
from src.spec import load_spec  # noqa: E402

CODE = "module m;\n  assign y = a & b;\nendmodule\n"
FIXED = "module m;\n  assign y = a | b;\nendmodule\n"
OK_TEXT = f"```verilog\n{FIXED}```"


def completion(content, **message):
    return {
        "id": "x", "object": "chat.completion", "created": 1, "model": "served/fake-1",
        "system_fingerprint": "fp-1", "provider": "FakeProvider",
        "choices": [{"index": 0, "finish_reason": "stop", "message": {"role": "assistant", "content": content, **message}}],
        "usage": {"prompt_tokens": 11, "completion_tokens": 7, "total_tokens": 18},
    }


class FakeServer:
    """Fake server. `reply(handler)` decides the reply for each request."""

    def __init__(self, reply):
        self.requests = []
        outer = self

        class Handler(BaseHTTPRequestHandler):
            def log_message(self, *a):
                pass

            def do_POST(self):
                body = json.loads(self.rfile.read(int(self.headers["Content-Length"])))
                outer.requests.append({"path": self.path, "body": body, "auth": self.headers.get("Authorization")})
                try:
                    reply(self)
                except OSError:
                    pass  # the client already closed the connection (timeout case)

        self.httpd = ThreadingHTTPServer(("127.0.0.1", 0), Handler)
        self.httpd.daemon_threads = True
        self.url = f"http://127.0.0.1:{self.httpd.server_address[1]}/v1"
        threading.Thread(target=self.httpd.serve_forever, daemon=True).start()

    def close(self):
        self.httpd.shutdown()
        self.httpd.server_close()


def send_json(handler, obj, status=200):
    data = json.dumps(obj).encode("utf-8")
    handler.send_response(status)
    handler.send_header("Content-Type", "application/json")
    handler.send_header("Content-Length", str(len(data)))
    handler.end_headers()
    handler.wfile.write(data)


@pytest.fixture
def serve():
    servers = []

    def start(reply):
        s = FakeServer(reply)
        servers.append(s)
        return s

    yield start
    for s in servers:
        s.close()


@pytest.fixture(autouse=True)
def clean_env(monkeypatch):
    for k in ("FIXER_SEED", "FIXER_PROVIDER", "FIXER_REASONING_EFFORT", "ZEN_BASE_URL", "ZEN_API_KEY"):
        monkeypatch.setenv(k, "")
    monkeypatch.setenv("FIXER_API_KEY", "test-key")


def http_fixer(tmp_path, server, **kw):
    return Fixer(results_dir=str(tmp_path / "res"), backend="http", base_url=server.url, model="fake-model", **kw)


def fix(f):
    return f.fix(CODE, [2], spec="spec")


# --- Normal answers ---------------------------------------------------------


def test_prompt_is_sent_as_is_and_without_tools(tmp_path, serve):
    s = serve(lambda h: send_json(h, completion(OK_TEXT)))
    r = fix(http_fixer(tmp_path, s))
    assert r.guard_ok and r.candidate == FIXED and r.infra_error is False and r.attempts == 1
    body = s.requests[0]["body"]
    assert s.requests[0]["path"] == "/v1/chat/completions"
    assert body["messages"] == build_messages("spec", CODE, [2])
    assert body["model"] == "fake-model" and body["temperature"] == 0.0
    # The core reason for switching paths: the model gets no tools at all.
    assert "tools" not in body and "tool_choice" not in body and "functions" not in body


def test_identity_and_usage_are_recorded(tmp_path, serve):
    s = serve(lambda h: send_json(h, completion(OK_TEXT)))
    r = fix(http_fixer(tmp_path, s))
    rec = json.loads((tmp_path / "res" / f"fix_{r.cache_key}.json").read_text(encoding="utf-8"))
    assert rec["backend"] == "http" and rec["agent"] is None and rec["base_url"] == s.url
    assert rec["served_model"] == "served/fake-1" and rec["served_provider"] == "FakeProvider"
    assert rec["system_fingerprint"] == "fp-1" and rec["finish_reason"] == "stop"
    assert rec["usage"] == {"prompt_tokens": 11, "completion_tokens": 7}


def test_seed_and_provider_are_sent_only_when_set(tmp_path, serve, monkeypatch):
    s = serve(lambda h: send_json(h, completion(OK_TEXT)))
    fix(http_fixer(tmp_path / "a", s))
    assert "seed" not in s.requests[-1]["body"] and "provider" not in s.requests[-1]["body"]
    monkeypatch.setenv("FIXER_SEED", "42")
    monkeypatch.setenv("FIXER_PROVIDER", "z-ai")
    fix(http_fixer(tmp_path / "b", s))
    body = s.requests[-1]["body"]
    assert body["seed"] == 42
    assert body["provider"] == {"only": ["z-ai"], "allow_fallbacks": False, "require_parameters": True}


def test_reasoning_effort_is_sent_recorded_and_keyed_only_when_set(tmp_path, serve, monkeypatch):
    s = serve(lambda h: send_json(h, completion(OK_TEXT)))
    msgs = build_messages("spec", CODE, [2])
    r = fix(http_fixer(tmp_path / "a", s))
    assert "reasoning_effort" not in s.requests[-1]["body"]
    default_key = http_fixer(tmp_path / "a", s)._cache_key(msgs)
    monkeypatch.setenv("FIXER_REASONING_EFFORT", "none")
    f = http_fixer(tmp_path / "b", s)
    r = fix(f)
    assert s.requests[-1]["body"]["reasoning_effort"] == "none"
    rec = json.loads((tmp_path / "b" / "res" / f"fix_{r.cache_key}.json").read_text(encoding="utf-8"))
    assert rec["reasoning_effort"] == "none"
    assert f._cache_key(msgs) != default_key


# --- Service disruptions ----------------------------------------------------


def test_slow_server_is_a_timeout(tmp_path, serve, monkeypatch):
    monkeypatch.setattr(fixer_mod, "HTTP_TIMEOUT", 0.3)

    def slow(h):
        time.sleep(1.5)
        send_json(h, completion(OK_TEXT))

    s = serve(slow)
    r = fix(http_fixer(tmp_path, s))
    assert r.infra_error is True and r.timed_out is True and r.candidate is None
    assert r.attempts == 1 and len(s.requests) == 1


def test_keep_alive_bytes_cannot_extend_the_deadline(tmp_path, serve, monkeypatch):
    """The SDK timeout only bounds the gap between bytes; the 300 s limit must stay hard."""
    monkeypatch.setattr(fixer_mod, "HTTP_TIMEOUT", 0.5)

    def trickle(h):
        h.send_response(200)
        h.send_header("Content-Type", "application/json")
        h.send_header("Content-Length", "100000")
        h.end_headers()
        for _ in range(50):
            h.wfile.write(b" ")
            h.wfile.flush()
            time.sleep(0.1)

    s = serve(trickle)
    t0 = time.time()
    r = fix(http_fixer(tmp_path, s))
    assert r.timed_out is True and r.infra_error is True
    assert time.time() - t0 < 3


@pytest.mark.parametrize("content,extra", [
    ("", {}),
    ("   \n", {}),
    (None, {"reasoning_content": "model hanya berpikir, tanpa jawaban"}),
])
def test_empty_content_is_a_service_error_not_a_wrong_answer(tmp_path, serve, content, extra):
    s = serve(lambda h: send_json(h, completion(content, **extra)))
    r = fix(http_fixer(tmp_path, s))
    assert r.infra_error is True and r.timed_out is False and r.candidate is None
    assert "empty content" in r.error and r.attempts == 1
    assert not list((tmp_path / "res").glob("fix_*.json"))  # not stored in the replay cache


@pytest.mark.parametrize("status", [429, 500, 503])
def test_http_errors_are_not_retried_silently(tmp_path, serve, status):
    s = serve(lambda h: send_json(h, {"error": {"message": "x"}}, status=status))
    r = fix(http_fixer(tmp_path, s))
    assert r.infra_error is True and r.timed_out is False and r.attempts == 1
    assert len(s.requests) == 1  # the bundled SDK retries twice without being counted


def test_response_without_choices_is_a_service_error(tmp_path, serve):
    s = serve(lambda h: send_json(h, {"error": {"message": "provider down"}}))
    r = fix(http_fixer(tmp_path, s))
    assert r.infra_error is True and "no choices" in r.error


def test_non_json_response_is_a_service_error(tmp_path, serve):
    def html(h):
        data = b"<html>gateway error</html>"
        h.send_response(200)
        h.send_header("Content-Type", "text/html")
        h.send_header("Content-Length", str(len(data)))
        h.end_headers()
        h.wfile.write(data)

    r = fix(http_fixer(tmp_path, serve(html)))
    assert r.infra_error is True and r.candidate is None


def test_unreachable_server_is_a_service_error(tmp_path, serve):
    """The SSH tunnel is down: nothing is listening on that port."""
    s = serve(lambda h: None)
    s.close()
    url = s.url
    s.close = lambda: None
    f = Fixer(results_dir=str(tmp_path / "res"), backend="http", base_url=url, model="fake-model")
    r = fix(f)
    assert r.infra_error is True and r.timed_out is False and r.attempts == 1


# --- Genuinely wrong model answers are still graded as answers --------------


def test_real_wrong_answers_are_not_service_errors(tmp_path, serve):
    s = serve(lambda h: send_json(h, completion("maaf, saya tidak bisa")))
    r = fix(http_fixer(tmp_path, s))
    assert r.infra_error is False and r.error == "no valid Verilog code in response"
    assert len(s.requests) == 2  # 1 + a retry that counts toward attempts
    assert r.attempts == 2


# --- API keys ---------------------------------------------------------------


def test_zen_key_is_never_sent_to_another_server(tmp_path, serve, monkeypatch):
    monkeypatch.setenv("ZEN_API_KEY", "zen-secret")
    monkeypatch.setenv("FIXER_API_KEY", "")
    s = serve(lambda h: send_json(h, completion(OK_TEXT)))
    r = fix(http_fixer(tmp_path, s))
    assert r.infra_error is True and "FIXER_API_KEY" in r.error
    assert s.requests == []


def test_fixer_api_key_is_used_for_other_servers(tmp_path, serve, monkeypatch):
    monkeypatch.setenv("ZEN_API_KEY", "zen-secret")
    monkeypatch.setenv("FIXER_API_KEY", "dgx-key")
    s = serve(lambda h: send_json(h, completion(OK_TEXT)))
    fix(http_fixer(tmp_path, s))
    assert s.requests[0]["auth"] == "Bearer dgx-key"


def test_zen_key_still_works_for_the_zen_server(tmp_path, monkeypatch):
    monkeypatch.setenv("ZEN_API_KEY", "zen-secret")
    monkeypatch.setenv("FIXER_API_KEY", "")
    assert Fixer(results_dir=str(tmp_path), backend="http").api_key == "zen-secret"


# --- The cli path is unchanged ----------------------------------------------


def test_cli_cache_key_is_unchanged(tmp_path, monkeypatch):
    monkeypatch.setenv("FIXER_SEED", "42")
    monkeypatch.setenv("FIXER_PROVIDER", "z-ai")
    for k in ("FIXER_BACKEND", "FIXER_MODEL", "ZEN_MODEL", "FIXER_AGENT"):
        monkeypatch.delenv(k, raising=False)
    msgs = build_messages("spec", CODE, [2])
    blob = json.dumps({"backend": "cli", "agent": "plan", "model": "opencode/big-pickle", "t": 0.0, "messages": msgs}, sort_keys=True, ensure_ascii=False)
    expected = hashlib.sha256(blob.encode("utf-8")).hexdigest()[:16]
    assert Fixer(results_dir=str(tmp_path), backend="cli")._cache_key(msgs) == expected


def test_http_cache_key_depends_on_seed_and_provider(tmp_path, monkeypatch):
    msgs = build_messages("spec", CODE, [2])
    base = Fixer(results_dir=str(tmp_path), backend="http")._cache_key(msgs)
    monkeypatch.setenv("FIXER_SEED", "42")
    seeded = Fixer(results_dir=str(tmp_path), backend="http")._cache_key(msgs)
    monkeypatch.setenv("FIXER_PROVIDER", "z-ai")
    pinned = Fixer(results_dir=str(tmp_path), backend="http")._cache_key(msgs)
    assert len({base, seeded, pinned}) == 3


# --- Through the Orchestrator -----------------------------------------------


def orchestrator(tmp_path, url, **kw):
    results = tmp_path / "results"
    kw.setdefault("escalate", False)
    return Orchestrator(
        results_dir=str(results), work_dir=str(tmp_path / "work"),
        fixer_factory=lambda: Fixer(results_dir=str(results), backend="http", base_url=url, model="fake-model"),
        **kw,
    )


@pytest.mark.skipif(shutil.which("iverilog") is None, reason="iverilog is not on PATH")
def test_outage_ends_as_api_unavailable_and_is_resumable(tmp_path, serve):
    pair = json.loads((ROOT / "data" / "injected" / "Prob012_xnorgate__logic_invert__L8.json").read_text(encoding="utf-8"))
    s = serve(lambda h: send_json(h, completion("")))
    rec = orchestrator(tmp_path, s.url).run(
        buggy=pair["buggy"], tb_path=str(ROOT / "Dataset" / "patched" / "Prob012_xnorgate_test.sv"),
        ref_path=str(ROOT / "Dataset" / "patched" / "Prob012_xnorgate_ref.sv"),
        spec=load_spec(pair["problem"]), problem_id=pair["problem"], key="outage",
    )
    assert rec["status"] == "LIMIT" and rec["reason"] == "api_unavailable"  # `--resume` retries this status
    assert rec["infra_errors"] == 3


@pytest.mark.skipif(shutil.which("iverilog") is None, reason="iverilog is not on PATH")
def test_end_to_end_prob012_through_real_simulator(tmp_path, serve):
    """A hand-written answer (not AI) goes through the guard and real Icarus."""
    pair = json.loads((ROOT / "data" / "injected" / "Prob012_xnorgate__logic_invert__L8.json").read_text(encoding="utf-8"))
    s = serve(lambda h: send_json(h, completion(f"```verilog\n{pair['fixed']}\n```")))
    rec = orchestrator(tmp_path, s.url).run(
        buggy=pair["buggy"], tb_path=str(ROOT / "Dataset" / "patched" / "Prob012_xnorgate_test.sv"),
        ref_path=str(ROOT / "Dataset" / "patched" / "Prob012_xnorgate_ref.sv"),
        spec=load_spec(pair["problem"]), problem_id=pair["problem"], bug_line=pair.get("bug_line"), key="e2e",
    )
    assert rec["status"] == "PASS"
    assert len(s.requests) == 1
    assert "tools" not in s.requests[0]["body"]
