# 05 · Operators

Arithmetic, comparison, ranges, `===` and logical operators (and the `and`/`or` precedence trap).

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_add_two_numbers.rb](01_add_two_numbers.rb) | [01_add_two_numbers.py](01_add_two_numbers.py) | Adding two numbers | `add_2_nums.rb` |
| [02_area_of_rectangle.rb](02_area_of_rectangle.rb) | [02_area_of_rectangle.py](02_area_of_rectangle.py) | Area (and perimeter) of a rectangle | `area_of_rectangle.rb` |
| [03_arithmetic_and_comparison.rb](03_arithmetic_and_comparison.rb) | [03_arithmetic_and_comparison.py](03_arithmetic_and_comparison.py) | Arithmetic, comparison and ranges | new |
| [04_logical_operators.rb](04_logical_operators.rb) | [04_logical_operators.py](04_logical_operators.py) | Logical operators: && || ! vs and or not | new |

Run a lesson and its twin side by side:

```bash
ruby 05_operators/01_add_two_numbers.rb
python 05_operators/01_add_two_numbers.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Power | `2**10` | `2**10` |
| Integer division | `17 / 5` | `17 // 5` |
| divmod | `17.divmod(5)` | `divmod(17, 5)` |
| Three-way compare | `a <=> b` | none |
| Between | `x.between?(1, 10)` | `1 <= x <= 10` |
| Clamp | `x.clamp(1, 10)` | `max(1, min(x, 10))` |
| Range | `(1..10)`, `(1...10)` | `range(1, 11)`, `range(1, 10)` |
| Logical | `&&  ||  !` | `and  or  not` |
| Safe navigation | `user&.name` | `user.name if user else None` |
| Increment | `x += 1` (no `++`) | `x += 1` |

## Watch out

- `and`/`or` have lower precedence than `=`: `ok = true and false` sets `ok` to `true`. Use `&&`/`||` for values, `and`/`or` only for control flow.
- Operators are methods: `5 + 3` is `5.+(3)`, so you can define `+`, `<=>`, `==` and `[]` on your own classes.
- `Integer()` raises on `"12abc"`, `to_i` returns 12. The original `add_2_nums.rb` used both without saying why.

## Exercises

1. Write `bmi(weight_kg, height_m)` and classify the result with `case` and ranges.
2. Implement `<=>` for a `Temperature` class and sort a list of them.
3. Predict, then check: `nil || false`, `false or nil`, `1 && 2`, `[] || :x` in Ruby and the Python equivalents.
