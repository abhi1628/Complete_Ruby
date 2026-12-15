# 11 · Methods

Defining methods, implicit return, predicate and bang names, default/keyword/splat arguments, recursion.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_defining_methods.rb](01_defining_methods.rb) | [01_defining_methods.py](01_defining_methods.py) | Defining methods | new |
| [02_arguments.rb](02_arguments.rb) | [02_arguments.py](02_arguments.py) | Default, keyword, splat and block arguments | new |
| [03_recursion.rb](03_recursion.rb) | [03_recursion.py](03_recursion.py) | Recursion | new |

Run a lesson and its twin side by side:

```bash
ruby 11_methods/01_defining_methods.rb
python 11_methods/01_defining_methods.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Define | `def add(a, b) = a + b` | `def add(a, b): return a + b` |
| Return value | last expression | explicit `return` |
| Keyword-only args | `def f(x, unit:)` | `def f(x, *, unit)` |
| Variadic | `*args`, `**opts` | `*args`, `**kwargs` |
| Block / callback | `&block`, `yield` | pass a function |
| Name style | `valid?`, `save!` | `is_valid()`, no bang |
| Recursion limit | SystemStackError | RecursionError |

## Watch out

- Python evaluates default arguments once, so `def f(x=[])` shares the list. Ruby evaluates defaults on every call, so `def f(x = [])` is safe.
- Parentheses are optional when calling a Ruby method, which is why DSLs read like prose. They are mandatory in Python.
- A method that ends in `?` should return true/false; one that ends in `!` is the surprising version of a method with the same name.

## Exercises

1. Write `average(*numbers, round_to: 2)` in both languages.
2. Write a recursive `sum_nested(array)` and an iterative version with a stack.
3. Write `retry_on(error_class, attempts: 3) { ... }` that re-runs the block.
