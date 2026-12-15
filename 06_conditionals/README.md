# 06 · Conditionals

`if`/`elsif`/`else`, `unless`, statement modifiers, the ternary operator and `case`/`when`.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_find_greater.rb](01_find_greater.rb) | [01_find_greater.py](01_find_greater.py) | Finding the greater of two numbers | `find_greater.rb` |
| [02_check_leap_year.rb](02_check_leap_year.rb) | [02_check_leap_year.py](02_check_leap_year.py) | Leap years in a range | `check_leap_year.rb` |
| [03_unless_and_modifiers.rb](03_unless_and_modifiers.rb) | [03_unless_and_modifiers.py](03_unless_and_modifiers.py) | unless and statement modifiers | new |
| [04_case_when.rb](04_case_when.rb) | [04_case_when.py](04_case_when.py) | case / when | new |

Run a lesson and its twin side by side:

```bash
ruby 06_conditionals/01_find_greater.rb
python 06_conditionals/01_find_greater.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Else-if | `elsif` | `elif` |
| If not | `unless x` | `if not x:` |
| One-line if | `puts 'x' if ok` | `if ok: print('x')` |
| Ternary | `ok ? 'a' : 'b'` | `'a' if ok else 'b'` |
| Switch | `case x when 1..5 then ...` | `match x: case n if 1 <= n <= 5:` |
| If returns a value | yes, `if` is an expression | no, use the conditional expression |

## Watch out

- `case`/`when` compares with `===`, so ranges, classes, regexes and lambdas all work as conditions. Python's `match` matches structure and needs guards for ranges.
- Avoid `unless ... else`; flip it to `if` so the reader doesn't have to negate twice.
- The original `check_leap_year.rb` printed nothing when the first year was bigger than the second; the new version swaps the bounds.

## Exercises

1. Write `fizzbuzz(n)` with `case` and `when` using `->(x) { (x % 15).zero? }` style lambdas.
2. Write `triangle_type(a, b, c)` that returns equilateral, isosceles, scalene or invalid.
3. Rewrite `grade` from `04_case_when.rb` with Python `match` and with an `if` chain. Which is clearer?
