"""Lesson 16.03 - Directories, paths and globbing (Python twin of 03_dirs_and_paths.rb)."""

import os
import shutil
import tempfile
from collections import Counter
from pathlib import Path


def extension_counts(directory: Path) -> dict[str, int]:
    files = [p for p in directory.rglob("*") if p.is_file()]
    return dict(sorted(Counter(p.suffix or "(none)" for p in files).items()))


def main() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        (root / "src" / "lib").mkdir(parents=True)
        for f in ["src/app.rb", "src/lib/util.rb", "src/lib/util.py", "README.md", "Makefile"]:
            (root / f).write_text(f"# {f}\n")
        print(f"glob **/*.rb: {sorted(str(p.relative_to(root)) for p in root.glob('**/*.rb'))}")
        print(f"children of src: {sorted(p.name for p in (root / 'src').iterdir())}")
        print(f"extension_counts: {extension_counts(root)}")
        path = root / "src" / "lib" / "util.rb"
        print(f"name={path.name} suffix={path.suffix} parent={path.parent.name} is_file={path.is_file()}")
        print(f"os.path.join => {os.path.join('a', 'b', 'c.txt')}  home: {Path.home().is_absolute()}")
        shutil.rmtree(root / "src")
        print(f"after rmtree src: {sorted(p.name for p in root.iterdir())}")


if __name__ == "__main__":
    main()
