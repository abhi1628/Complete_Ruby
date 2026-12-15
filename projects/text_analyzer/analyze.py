#!/usr/bin/env python3
"""Text analyzer CLI - Python twin of analyze.rb.

python projects/text_analyzer/analyze.py
python projects/text_analyzer/analyze.py essay.txt --top 10
cat essay.txt | python projects/text_analyzer/analyze.py - --json
"""

import argparse
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from text_analyzer import analyze, format_report  # noqa: E402


def main(argv: list[str]) -> None:
    parser = argparse.ArgumentParser(description="Text statistics and readability")
    parser.add_argument("file", nargs="?", default=str(HERE / "sample.txt"))
    parser.add_argument("--json", action="store_true")
    parser.add_argument("--top", type=int, default=5)
    args = parser.parse_args(argv)
    text = sys.stdin.read() if args.file == "-" else Path(args.file).read_text(encoding="utf-8")
    report = analyze(text, top_n=args.top)
    print(json.dumps(report, indent=2) if args.json else format_report(report))


if __name__ == "__main__":
    main(sys.argv[1:])
