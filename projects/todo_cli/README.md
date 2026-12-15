# Todo CLI

A command-line task manager that stores tasks in a JSON file.

**Ruby ideas on show:** `OptionParser`, immutable `Data` objects with `with`, `include Enumerable`, custom error classes, `Date` parsing, dependency-free JSON persistence.
**Python twin:** `argparse`, `@dataclass(frozen=True)` with `dataclasses.replace`, the iterator protocol, `match`.

```bash
ruby projects/todo_cli/todo.rb demo                    # runs every command on a throwaway file
ruby projects/todo_cli/todo.rb add "Write README" -p high --due +2d -t docs
ruby projects/todo_cli/todo.rb list                    # pending tasks, most urgent first
ruby projects/todo_cli/todo.rb list --all --tag docs
ruby projects/todo_cli/todo.rb done 1
ruby projects/todo_cli/todo.rb stats

python projects/todo_cli/todo.py demo                  # same commands, same output
```

Tasks go to `./todo.json` unless you pass `--file PATH` or set `TODO_FILE`. Due dates accept `YYYY-MM-DD`, `today`, `tomorrow` or `+3d`.

| File | What it does |
|---|---|
| `lib/todo_list.rb` / `todo_list.py` | `Task` value object and `TodoList` (add, complete, remove, agenda, overdue, stats) |
| `todo.rb` / `todo.py` | Command-line front end |
| `test/todo_list_test.rb` / `test/test_todo_list.py` | 7 Minitest tests / 9 pytest tests |

## Ideas to extend it

1. Add `edit ID --title ...` and `undo` (keep the previous JSON in `todo.json.bak`).
2. Add recurring tasks (`--every week`) that re-create themselves when completed.
3. Colour overdue tasks red with ANSI escapes (`"\e[31m...\e[0m"`).
