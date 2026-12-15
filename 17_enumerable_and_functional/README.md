# 17 · Enumerable and functional style

Chaining `map`/`select`/`reduce`, lazy and infinite sequences, windows, zip and combinatorics.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_map_select_reduce.rb](01_map_select_reduce.rb) | [01_map_select_reduce.py](01_map_select_reduce.py) | map, select, reduce and friends | new |
| [02_lazy_enumerators.rb](02_lazy_enumerators.rb) | [02_lazy_enumerators.py](02_lazy_enumerators.py) | Lazy enumerators and infinite sequences | new |
| [03_slices_windows_and_zip.rb](03_slices_windows_and_zip.rb) | [03_slices_windows_and_zip.py](03_slices_windows_and_zip.py) | each_slice, each_cons, zip, product, combination | new |

Run a lesson and its twin side by side:

```bash
ruby 17_enumerable_and_functional/01_map_select_reduce.rb
python 17_enumerable_and_functional/01_map_select_reduce.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Transform | `map` | comprehension / `map()` |
| Filter | `select` / `reject` | comprehension / `filter()` |
| Fold | `reduce(0) { }` / `sum` | `functools.reduce` / `sum` |
| First match | `find` | `next(x for x in xs if ...)` |
| Filter + map | `filter_map` | comprehension with `if` |
| Infinite range | `(1..)` | `itertools.count(1)` |
| Lazy | `.lazy` | generators are lazy already |
| Sliding window | `each_cons(3)` | `zip`/slices (`pairwise` for 2) |
| Cartesian product | `a.product(b)` | `itertools.product` |
| Combinations | `a.combination(2)` | `itertools.combinations` |

## Watch out

- Without `.lazy`, `(1..Float::INFINITY).map { }` never finishes. Python generators don't have this problem.
- Ruby `zip` pads the shorter array with `nil`; Python `zip` stops at the shorter one (`zip(strict=True)` raises).
- `each_with_object` is usually clearer than `reduce` when you build a hash or array.

## Exercises

1. From a list of orders, find each customer's biggest order with `group_by` and `max_by`.
2. Print the first 10 numbers that are both squares and triangular, lazily.
3. Compute a 7-day moving average of random temperatures with `each_cons`.
