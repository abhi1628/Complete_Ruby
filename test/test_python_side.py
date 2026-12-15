"""Python side of the test suite.

* every Python twin and project script runs cleanly as its own process
* every case in parity_cases.json gives the same answer as the Ruby lesson
"""

from __future__ import annotations

import importlib.util
import json
import os
import re
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
LESSONS = sorted(ROOT.glob("[0-9][0-9]_*/*.py"))
LIBRARY_MODULES = {"todo_list.py", "text_analyzer.py", "html_dsl.py"}
PROJECT_SCRIPTS = sorted(p for p in ROOT.glob("projects/*/*.py") if p.name not in LIBRARY_MODULES)
CASES = json.loads((ROOT / "test" / "parity_cases.json").read_text())


def rel(path: Path) -> str:
    return path.relative_to(ROOT).as_posix()


def required_python(path: Path) -> tuple[int, int] | None:
    head = "".join(path.read_text(encoding="utf-8").splitlines(keepends=True)[:6])
    m = re.search(r"Requires: Python (\d+)\.(\d+)\+", head)
    return (int(m.group(1)), int(m.group(2))) if m else None


@pytest.mark.parametrize("script", LESSONS + PROJECT_SCRIPTS, ids=rel)
def test_script_runs(script: Path, tmp_path: Path) -> None:
    needed = required_python(script)
    if needed and sys.version_info < needed:
        pytest.skip(f"needs Python {needed[0]}.{needed[1]}+")
    env = {**os.environ, "PYTHONIOENCODING": "utf-8"}
    result = subprocess.run(
        [sys.executable, "-W", "error", str(script)],
        input="",
        capture_output=True,
        text=True,
        encoding="utf-8",
        cwd=tmp_path,
        env=env,
        timeout=60,
    )
    assert result.returncode == 0, result.stderr
    assert (result.stdout + result.stderr).strip()


def load(file: str):
    path = ROOT / f"{file}.py"
    spec = importlib.util.spec_from_file_location("lesson_" + re.sub(r"\W", "_", file), path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def normalise(value):
    """Tuples become lists so they compare equal to JSON arrays."""
    if isinstance(value, (list, tuple)):
        return [normalise(v) for v in value]
    if isinstance(value, dict):
        return {k: normalise(v) for k, v in value.items()}
    return value


@pytest.mark.parametrize("case", CASES, ids=lambda c: f"{c['file'].split('/')[-1]}:{c['python']}{c['args']}")
def test_parity_with_ruby(case: dict) -> None:
    fn = getattr(load(case["file"]), case["python"])
    assert normalise(fn(*case["args"])) == case["expected"]
