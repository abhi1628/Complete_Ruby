# 03 · Strings

Creating strings, quotes and interpolation, escaping quotes, concatenation, heredocs and formatted output.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_creating_strings.rb](01_creating_strings.rb) | [01_creating_strings.py](01_creating_strings.py) | Creating strings | `creating_strings.rb` |
| [02_quotes_difference.rb](02_quotes_difference.rb) | [02_quotes_difference.py](02_quotes_difference.py) | Single vs double quotes | `quotes_difference.rb` |
| [03_print_quoted_string.rb](03_print_quoted_string.rb) | [03_print_quoted_string.py](03_print_quoted_string.py) | Printing quotes inside strings | `print_quoted_string.rb` |
| [04_concatenation.rb](04_concatenation.rb) | [04_concatenation.py](04_concatenation.py) | Concatenating strings | `concate_strings.rb` |
| [05_interpolation.rb](05_interpolation.rb) | [05_interpolation.py](05_interpolation.py) | String interpolation | `interpolation.rb` |
| [06_heredocs_and_format.rb](06_heredocs_and_format.rb) | [06_heredocs_and_format.py](06_heredocs_and_format.py) | Heredocs and formatted output | new |

Run a lesson and its twin side by side:

```bash
ruby 03_strings/01_creating_strings.rb
python 03_strings/01_creating_strings.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Interpolation | `"Hi #{name}"` | `f"Hi {name}"` |
| No interpolation | `'Hi #{name}'` | `"Hi {name}"` |
| Multi-line text | `<<~TEXT ... TEXT` | `"""..."""` + `textwrap.dedent` |
| Triple quotes | not real: `'''a'''` is `'' 'a' ''` | real multi-line strings |
| Append in place | `s << 'x'` (mutable copy needed) | impossible, `s += 'x'` makes a new str |
| Join | `%w[a b].join(' ')` | `' '.join(['a', 'b'])` |
| Repeat | `'ab' * 3` | `'ab' * 3` |
| Format | `format('%05.1f', x)` | `f"{x:05.1f}"` |
| Thousands separator | manual (`gsub`/`scan`) | `f"{n:,}"` |

## Watch out

- Ruby has no triple-quoted strings. The originals `creating_strings.rb` and `quotes_difference.rb` relied on them; this folder explains what really happens.
- With `# frozen_string_literal: true` (used in every file here, and Ruby's future default) `"a" << "b"` raises `FrozenError`. Ruby 3.4+ already warns. Start from `+''` or `.dup`.
- `'#{x}'` prints the braces literally. In Python you forget the `f` prefix to get the same bug.

## Exercises

1. Build a receipt with a heredoc and `format`, then the same in Python with an f-string.
2. Write `wrap(text, width)` that breaks a paragraph into lines no longer than `width`.
3. Show three ways to put a double quote inside a Ruby string and three in Python.
