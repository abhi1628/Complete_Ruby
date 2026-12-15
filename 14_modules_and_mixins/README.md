# 14 · Modules and mixins

Modules as namespaces, mixins with `include` and `extend`, and getting dozens of methods from `Comparable` and `Enumerable`.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_modules_as_namespaces.rb](01_modules_as_namespaces.rb) | [01_modules_as_namespaces.py](01_modules_as_namespaces.py) | Modules as namespaces and function libraries | new |
| [02_mixins_and_comparable.rb](02_mixins_and_comparable.rb) | [02_mixins_and_comparable.py](02_mixins_and_comparable.py) | Mixins: include, extend, Comparable | new |
| [03_enumerable.rb](03_enumerable.rb) | [03_enumerable.py](03_enumerable.py) | Write each, get 50+ methods: the Enumerable mixin | new |

Run a lesson and its twin side by side:

```bash
ruby 14_modules_and_mixins/01_modules_as_namespaces.rb
python 14_modules_and_mixins/01_modules_as_namespaces.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Namespace | `module Geometry ... end` | a `.py` file (module) |
| Mixin | `include Greetable` | multiple inheritance |
| Class-level mixin | `extend Countable` | `@classmethod` in a base |
| Ordering for free | `Comparable` + `<=>` | `@total_ordering` |
| Collection methods for free | `Enumerable` + `each` | `__iter__` + built-ins |
| Lookup order | `Klass.ancestors` | `Klass.__mro__` |

## Watch out

- `include` adds instance methods, `extend` adds methods to one object (often the class itself).
- A class that defines `each` and includes `Enumerable` gets `map`, `select`, `sort_by`, `group_by`, `each_slice` and 50+ more.
- Ruby has single inheritance plus mixins; Python allows real multiple inheritance.

## Exercises

1. Make a `Deck` of cards that includes `Enumerable` and can `shuffle`, `first(5)` and `group_by(&:suit)`.
2. Write a `Loggable` module that adds `log(msg)` with the class name as prefix.
3. Implement `Version` comparison for strings like `"1.10.0-beta"`.
