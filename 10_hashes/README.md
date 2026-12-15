# 10 · Hashes

Hashes (Python dicts): creating, reading safely, iterating, transforming, default values and counting.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_hash_basics.rb](01_hash_basics.rb) | [01_hash_basics.py](01_hash_basics.py) | Hash basics | new |
| [02_iteration_and_transforms.rb](02_iteration_and_transforms.rb) | [02_iteration_and_transforms.py](02_iteration_and_transforms.py) | Iterating and transforming hashes | new |
| [03_default_values_and_counting.rb](03_default_values_and_counting.rb) | [03_default_values_and_counting.py](03_default_values_and_counting.py) | Default values, counting and grouping | new |

Run a lesson and its twin side by side:

```bash
ruby 10_hashes/01_hash_basics.rb
python 10_hashes/01_hash_basics.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Literal | `{ name: 'x' }` (symbol keys) | `{'name': 'x'}` |
| Missing key | `h[:x] # => nil` | KeyError |
| Safe read | `h.fetch(:x, default)` | `d.get('x', default)` |
| Nested read | `h.dig(:a, :b)` | chained `.get()` |
| Merge | `a.merge(b)` | `a \| b` |
| Transform values | `h.transform_values { }` | dict comprehension |
| Counter | `Hash.new(0)` or `tally` | `Counter` |
| Grouping | `group_by` | `defaultdict(list)` |
| Remove | `h.delete(:k)` | `d.pop('k')` |

## Watch out

- `Hash.new([])` shares one array for every missing key, and `<<` on it stores nothing. Use `Hash.new { |h, k| h[k] = [] }`.
- Symbol and string keys are different: `h[:name]` won't find `h['name']`. JSON parsing gives string keys unless you pass `symbolize_names: true`.
- Both languages keep insertion order.

## Exercises

1. Count word frequencies in a paragraph and print the top 5 with `max_by(5)`.
2. Invert a hash of `student => house` into `house => [students]`.
3. Deep-merge two nested config hashes (write the recursion yourself).
