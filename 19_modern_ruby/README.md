# 19 · Modern Ruby (3.0 to 4.0)

Pattern matching, endless methods, hash shorthand, argument forwarding, `it`, and what Ruby 4.0 added.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_pattern_matching.rb](01_pattern_matching.rb) | [01_pattern_matching.py](01_pattern_matching.py) | Pattern matching with case/in (Ruby 3.0+) | new |
| [02_modern_syntax.rb](02_modern_syntax.rb) | [02_modern_syntax.py](02_modern_syntax.py) | Modern syntax from Ruby 3.0-3.3 | new |
| [03_it_block_param.rb](03_it_block_param.rb) | [03_it_block_param.py](03_it_block_param.py) | `it`, chilled strings and other Ruby 3.4 changes (Ruby 3.4+) | new |
| [04_ruby4_features.rb](04_ruby4_features.rb) | [04_ruby4_features.py](04_ruby4_features.py) | What's new in Ruby 4.0 (released 25 Dec 2025) (Ruby 4.0+) | new |

Run a lesson and its twin side by side:

```bash
ruby 19_modern_ruby/01_pattern_matching.rb
python 19_modern_ruby/01_pattern_matching.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Pattern matching | `case x in {type: 'click', x:}` | `match x: case {'type': 'click', 'x': x}:` |
| Destructure into variables | `config => {db: {port:}}` | `match` with one `case` |
| Boolean pattern test | `x in {name: String}` | none |
| Find pattern | `in [*, String => s, *]` | none |
| Hash shorthand | `{x:, y:}` | `dict(x=x, y=y)` |
| One-line method | `def sq(x) = x * x` | a normal `def` |
| Implicit block param | `it` (3.4), `_1` (2.7) | none (name it) |
| Set | core class in 4.0 | built in |

## Watch out

- `03_it_block_param.rb` needs Ruby 3.4+ and `04_ruby4_features.rb` needs Ruby 4.0+. The test runner skips them on older versions (look for the `# Requires:` header).
- Ruby 4.0 (December 2025) made `Set` a core class, added `Array#rfind`, allowed `&&`/`||` at the start of a continuation line, renamed `Ractor#take` to `Ractor#value` and shipped the new ZJIT compiler (`ruby --zjit`).
- Ruby 3.4 changed `Hash#inspect` to `{name: "Ruby"}` and made string literals "chilled" (a warning when mutated).

## Exercises

1. Parse a list of shell-like commands (`["add", "milk", "2"]`) with pattern matching.
2. Rewrite three methods from earlier lessons as endless methods.
3. Use `Data.define` + pattern matching to evaluate a tiny expression tree (`Add`, `Mul`, `Num`).
