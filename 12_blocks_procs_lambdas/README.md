# 12 · Blocks, procs and lambdas

Ruby's most distinctive feature: blocks and `yield`, Proc vs lambda, closures, composition and currying.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_blocks_and_yield.rb](01_blocks_and_yield.rb) | [01_blocks_and_yield.py](01_blocks_and_yield.py) | Blocks and yield | new |
| [02_procs_and_lambdas.rb](02_procs_and_lambdas.rb) | [02_procs_and_lambdas.py](02_procs_and_lambdas.py) | Procs and lambdas | new |
| [03_closures.rb](03_closures.rb) | [03_closures.py](03_closures.py) | Closures | new |

Run a lesson and its twin side by side:

```bash
ruby 12_blocks_procs_lambdas/01_blocks_and_yield.rb
python 12_blocks_procs_lambdas/01_blocks_and_yield.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Pass code to a method | block `{ \|x\| ... }` | a function or `lambda` |
| Call the block | `yield x` | `fn(x)` |
| Setup/teardown | method that yields | `with` + `@contextmanager` |
| Anonymous function | `->(x) { x * 2 }` | `lambda x: x * 2` |
| Multi-line anonymous | `lambda do ... end` | not possible, use `def` |
| Compose | `f >> g` | write a helper |
| Partial application | `.curry` | `functools.partial` |
| Method as value | `method(:name)`, `&:upcase` | `str.upper`, `methodcaller` |
| Rebind outer variable | just assign | `nonlocal` |

## Watch out

- `return` inside a `proc` returns from the method around it; inside a `lambda` it only leaves the lambda.
- Procs ignore extra or missing arguments; lambdas (and all Python callables) are strict.
- Blocks can change outer local variables directly. Python needs `nonlocal` for the same thing.

## Exercises

1. Write `my_map(array) { |x| ... }` and `my_select` using only `each` and `yield`.
2. Write `with_timing(label) { ... }` in Ruby and the same as a Python context manager.
3. Build a `pipeline(*lambdas)` that composes any number of steps with `>>`.
