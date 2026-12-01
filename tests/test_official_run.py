"""Official v3 runs (`results/v3/`) may only go through the `http` backend."""

import subprocess
import sys

import pytest

from src.official_run import ROOT, check_official_backend, is_official


@pytest.mark.parametrize("out", ["results/v3", "results/v3/f1/x400", str(ROOT / "results" / "v3" / "a")])
def test_v3_folders_are_official(out):
    assert is_official(out)


@pytest.mark.parametrize("out", ["results/gate2", "results/v3_draft", "results/dgx/compare_qwen38", "results"])
def test_other_folders_are_not_official(out):
    assert not is_official(out)


@pytest.mark.parametrize("backend", ["", "cli", "cli_sandbox", "CLI"])
def test_official_run_refuses_non_http(backend):
    with pytest.raises(SystemExit, match="FIXER_BACKEND=http"):
        check_official_backend("results/v3/f1", {"FIXER_BACKEND": backend})


def test_official_run_accepts_http_and_other_folders_are_untouched():
    check_official_backend("results/v3/f1", {"FIXER_BACKEND": "http"})
    check_official_backend("results/v3/f1", {"FIXER_BACKEND": " HTTP "})
    check_official_backend("results/gate2", {"FIXER_BACKEND": "cli"})


def test_run_pipeline_stops_before_touching_v3_folder(tmp_path):
    out = ROOT / "results" / "v3" / "_test_should_not_exist"
    env = {k: v for k, v in __import__("os").environ.items() if k != "FIXER_BACKEND"}
    env["FIXER_BACKEND"] = "cli_sandbox"
    r = subprocess.run(
        [sys.executable, str(ROOT / "scripts" / "run_pipeline.py"), "--pair", "Prob012_xnorgate__logic_invert__L8", "--out", str(out)],
        capture_output=True, text=True, env=env, timeout=60,
    )
    assert r.returncode != 0 and "FIXER_BACKEND=http" in r.stderr
    assert not out.exists()
