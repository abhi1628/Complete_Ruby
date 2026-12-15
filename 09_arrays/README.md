# 09 · Arrays

Creating, reading, changing, transforming, slicing and destructuring arrays (Python lists).

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_array_basics.rb](01_array_basics.rb) | [01_array_basics.py](01_array_basics.py) | Array basics | new |
| [02_array_methods.rb](02_array_methods.rb) | [02_array_methods.py](02_array_methods.py) | Transforming arrays | new |
| [03_slicing_and_destructuring.rb](03_slicing_and_destructuring.rb) | [03_slicing_and_destructuring.py](03_slicing_and_destructuring.py) | Slicing, destructuring and splat | new |

Run a lesson and its twin side by side:

```bash
ruby 09_arrays/01_array_basics.rb
python 09_arrays/01_array_basics.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Append | `a << x`, `a.push(x)` | `a.append(x)` |
| Remove last / first | `a.pop`, `a.shift` | `a.pop()`, `a.pop(0)` |
| Delete by value | `a.delete(x)` (all) | `a.remove(x)` (first) |
| Missing index | `a[99] # => nil` | IndexError |
| Last n | `a.last(2)` | `a[-2:]` |
| Map / filter | `map`, `select`, `reject` | list comprehensions |
| Count values | `a.tally` | `Counter(a)` |
| Unique | `a.uniq` | `list(dict.fromkeys(a))` |
| Difference | `a - b` | `[x for x in a if x not in b]` |
| Chunks | `a.each_slice(3)` | `itertools.batched(a, 3)` (3.12+) |
| Splat | `first, *rest = a` | `first, *rest = a` |

## Watch out

- `Array.new(3, [])` (and Python `[[]] * 3`) put the SAME inner array in every slot. Use the block form `Array.new(3) { [] }`.
- `sort!`, `uniq!` and friends mutate and can return `nil`. Python's `list.sort()` always returns `None`.
- Ruby `a[1, 3]` means start 1, length 3. Python has no start/length form.

## Exercises

1. Rotate an array by k places without `rotate`.
2. Write `chunk_by_sum(numbers, limit)` that groups numbers into chunks whose sum stays under limit.
3. Merge two sorted arrays into one sorted array in O(n) without calling `sort`.
