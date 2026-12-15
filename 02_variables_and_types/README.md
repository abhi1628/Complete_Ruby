# 02 · Variables and types

Everything is an object: finding types, numbers, conversions, `nil`, truthiness, symbols and constants.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_find_datatype.rb](01_find_datatype.rb) | [01_find_datatype.py](01_find_datatype.py) | Finding the type of a value | `find_datatype.rb` |
| [02_numbers.rb](02_numbers.rb) | [02_numbers.py](02_numbers.py) | Numbers: Integer, Float, Rational, Complex | new |
| [03_type_conversion.rb](03_type_conversion.rb) | [03_type_conversion.py](03_type_conversion.py) | Converting between types | new |
| [04_nil_and_truthiness.rb](04_nil_and_truthiness.rb) | [04_nil_and_truthiness.py](04_nil_and_truthiness.py) | nil and truthiness | new |
| [05_symbols_and_constants.rb](05_symbols_and_constants.rb) | [05_symbols_and_constants.py](05_symbols_and_constants.py) | Variables, constants and symbols | new |

Run a lesson and its twin side by side:

```bash
ruby 02_variables_and_types/01_find_datatype.rb
python 02_variables_and_types/01_find_datatype.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Type of a value | `x.class` | `type(x)` |
| Type check | `x.is_a?(Integer)` | `isinstance(x, int)` |
| Capability check | `x.respond_to?(:each)` | `hasattr(x, '__iter__')` |
| Integer division | `7 / 2 # => 3` | `7 // 2` |
| True division | `7.fdiv(2)` | `7 / 2` |
| Strict parse | `Integer('42')` | `int('42')` |
| Lenient parse | `'42abc'.to_i # => 42` | none |
| Exact fractions | `1r / 3` | `Fraction(1, 3)` |
| Null | `nil` | `None` |
| Falsy values | only `nil` and `false` | `None, False, 0, '', [], {}` |
| Default if nil | `x || 'default'`, `x ||= v` | `x or 'default'` |
| Interned name | `:symbol` | no symbols (strings or `Enum`) |

## Watch out

- `0`, `""` and `[]` are **truthy** in Ruby. Code like `if items` that works in Python is always true in Ruby: use `items.empty?`.
- `respond_to?(:to_i)` does not mean "is an Integer". The original `find_datatype.rb` used it that way; strings respond to `to_i` too.
- `to_i` silently returns `0` for junk input. Prefer `Integer(text, exception: false)` when you need to detect bad input.

## Exercises

1. Write `describe(value)` that returns `"empty"` for `nil`, `""`, `[]` and `{}` and `"present"` otherwise. Write the Python twin and compare.
2. Use `Rational` to add 0.1 ten times exactly, then do the same with floats and print the difference.
3. Convert `"0b1010"`, `"0o17"` and `"0xff"` to integers with `Integer()`. Which Python call does the same?
