# 01 · Getting started

Printing output, escape characters, reading input and the difference between `puts`, `print`, `p` and `pp`.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_displaying_output.rb](01_displaying_output.rb) | [01_displaying_output.py](01_displaying_output.py) | Displaying output | `displaying_output.rb` |
| [02_escape_chars.rb](02_escape_chars.rb) | [02_escape_chars.py](02_escape_chars.py) | Escape characters | `escape_chars.rb` |
| [03_user_input.rb](03_user_input.rb) | [03_user_input.py](03_user_input.py) | Reading user input | `user_defined_inputs.rb` |
| [04_p_pp_and_inspect.rb](04_p_pp_and_inspect.rb) | [04_p_pp_and_inspect.py](04_p_pp_and_inspect.py) | p, pp, inspect and comments | new |

Run a lesson and its twin side by side:

```bash
ruby 01_getting_started/01_displaying_output.rb
python 01_getting_started/01_displaying_output.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Print with newline | `puts 'hi'` | `print('hi')` |
| Print without newline | `print 'hi'` | `print('hi', end='')` |
| Debug print | `p obj` (returns obj) | `print(repr(obj))` |
| Pretty print | `pp data` | `pprint(data)` |
| Read a line | `gets.chomp` (nil at EOF) | `input()` (raises EOFError) |
| Command-line args | `ARGV` | `sys.argv[1:]` |
| Block comment | `=begin ... =end` | none (use `#` or a docstring) |

## Watch out

- Only double-quoted Ruby strings process escapes like `\t`; in Python both quote styles do, and `r"..."` turns them off.
- `gets` keeps the trailing newline. Always `chomp` it (the original `user_defined_inputs.rb` printed it raw).
- `gets` returns `nil` when input ends, so `gets.chomp` raises `NoMethodError` on empty stdin. Use `gets&.chomp`.

## Exercises

1. Print a 5-line ASCII banner using one `puts` call with several arguments.
2. Ask for a name and an age and print `"<name> will be <age + 10> in ten years"`.
3. Print a string containing a tab, a quote and a backslash, first with `puts`, then with `p`. Explain the difference.
