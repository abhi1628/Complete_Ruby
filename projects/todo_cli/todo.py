#!/usr/bin/env python3
"""Todo CLI - Python twin of todo.rb (argparse instead of OptionParser).

python projects/todo_cli/todo.py add "Write README" --priority high --due +2d --tag docs
python projects/todo_cli/todo.py list [--all] [--tag docs]
python projects/todo_cli/todo.py done 1 | rm 1 | stats | demo
"""

from __future__ import annotations

import argparse
import os
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from todo_list import PRIORITIES, TodoError, TodoList  # noqa: E402


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(prog="todo.py", description="A small todo manager")
    p.add_argument("command", nargs="?", default="help", help="add list done rm stats demo help")
    p.add_argument("args", nargs="*")
    p.add_argument("-f", "--file", default=os.environ.get("TODO_FILE", "todo.json"))
    p.add_argument("-p", "--priority", default="normal")
    p.add_argument("-d", "--due")
    p.add_argument("-t", "--tag", action="append", default=[])
    p.add_argument("-a", "--all", action="store_true")
    return p


def run(argv: list[str], out=sys.stdout) -> int:
    parser = build_parser()
    opts = parser.parse_args(argv)
    if opts.command == "help":
        parser.print_help(out)
        return 0
    if opts.command == "demo":
        return demo(out)
    try:
        dispatch(opts, out)
        return 0
    except TodoError as e:
        print(f"error: {e}", file=out)
        return 1


def dispatch(opts: argparse.Namespace, out) -> None:
    todo = TodoList(opts.file)
    if opts.priority not in PRIORITIES:
        raise TodoError(f"priority must be one of {', '.join(PRIORITIES)}")
    try:
        match opts.command:
            case "add":
                print(f"added: {todo.add(' '.join(opts.args), opts.priority, opts.due, opts.tag)}", file=out)
            case "list":
                tasks = sorted(todo, key=lambda t: t.id) if opts.all else todo.agenda()
                if opts.tag:
                    tasks = [t for t in tasks if opts.tag[-1].lower() in t.tags]
                print("\n".join(map(str, tasks)) or "nothing to do", file=out)
            case "done":
                print(f"completed: {todo.complete(int(opts.args[0]))}", file=out)
            case "rm":
                print(f"removed: {todo.remove(int(opts.args[0]))}", file=out)
            case "stats":
                for k, v in todo.stats().items():
                    print(f"{k:<12} {v}", file=out)
            case other:
                raise TodoError(f"unknown command {other!r} (try help)")
    except (ValueError, IndexError):
        raise TodoError("please give a numeric task id") from None


def demo(out) -> int:
    with tempfile.TemporaryDirectory() as tmp:
        file = str(Path(tmp) / "demo.json")
        for argv in (
            ["add", "Buy", "milk", "--due", "today", "--tag", "home"],
            ["add", "Write the README", "-p", "high", "--due", "+2d", "-t", "docs"],
            ["add", "Learn pattern matching", "-p", "low", "-t", "ruby"],
            ["done", "1"],
            ["list"],
            ["list", "--all"],
            ["stats"],
            ["rm", "99"],
        ):
            print(f"$ todo {' '.join(argv)}", file=out)
            run([*argv, "--file", file], out)
    return 0


if __name__ == "__main__":
    sys.exit(run(sys.argv[1:] or ["demo"]))
