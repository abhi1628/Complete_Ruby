# 16 · Files and data formats

Reading and writing files, JSON and YAML, directories, paths and globbing. All demos write to a temp folder.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_read_write_files.rb](01_read_write_files.rb) | [01_read_write_files.py](01_read_write_files.py) | Reading and writing files | new |
| [02_json_and_yaml.rb](02_json_and_yaml.rb) | [02_json_and_yaml.py](02_json_and_yaml.py) | JSON and YAML | new |
| [03_dirs_and_paths.rb](03_dirs_and_paths.rb) | [03_dirs_and_paths.py](03_dirs_and_paths.py) | Directories, paths and globbing | new |

Run a lesson and its twin side by side:

```bash
ruby 16_file_io/01_read_write_files.rb
python 16_file_io/01_read_write_files.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Read all | `File.read(path)` | `Path(path).read_text()` |
| Write all | `File.write(path, text)` | `Path(path).write_text(text)` |
| Auto-close | `File.open(path) { \|f\| }` | `with open(path) as f:` |
| Lines | `File.foreach(path)` | `for line in f:` |
| JSON | `JSON.parse` / `JSON.generate` | `json.loads` / `json.dumps` |
| YAML | built in (`require 'yaml'`) | needs PyYAML |
| Glob | `Dir.glob('**/*.rb')` | `Path().glob('**/*.rb')` |
| Temp dir | `Dir.mktmpdir { }` | `tempfile.TemporaryDirectory()` |
| Delete tree | `FileUtils.rm_rf` | `shutil.rmtree` |

## Watch out

- Pass a block to `File.open` so the file is closed even if an exception happens (Python's `with`).
- Use `YAML.safe_load` for untrusted input; `YAML.load` can build arbitrary objects in older versions.
- `File.readlines(path, chomp: true)` drops the newlines for you.

## Exercises

1. Write `word_count(path)` that streams a big file line by line.
2. Convert a JSON array of objects into a Markdown table.
3. Find the 5 largest files under a directory with `Dir.glob` and `File.size`.
