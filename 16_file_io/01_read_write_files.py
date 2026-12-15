"""Lesson 16.01 - Reading and writing files (Python twin of 01_read_write_files.rb)."""

import tempfile
from pathlib import Path


def line_stats(path: Path) -> dict:
    lines = path.read_text(encoding="utf-8").splitlines()
    return {"lines": len(lines), "words": sum(len(line.split()) for line in lines), "longest": max(lines, key=len)}


def main() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "notes.txt"
        path.write_text("Ruby was created by Matz.\nPython was created by Guido.\n", encoding="utf-8")
        with path.open("a", encoding="utf-8") as f:  # 'with' is Ruby's File.open block
            f.write("Both appeared in the 1990s.\n")
        print(path.read_text(encoding="utf-8"), end="")
        with path.open(encoding="utf-8") as f:
            for n, line in enumerate(f, 1):
                print(f"{n}: {line.rstrip()}")
        print(f"size={path.stat().st_size} bytes, exists={path.exists()}, suffix={path.suffix}")
        print(f"stats={line_stats(path)}")


if __name__ == "__main__":
    main()
