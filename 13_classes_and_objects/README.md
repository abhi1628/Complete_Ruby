# 13 · Classes and objects

Classes, attributes, inheritance, `super`, visibility, class methods, operator overloading, `Struct` and `Data`.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_classes.rb](01_classes.rb) | [01_classes.py](01_classes.py) | Classes, attributes and instances | new |
| [02_inheritance.rb](02_inheritance.rb) | [02_inheritance.py](02_inheritance.py) | Inheritance and super | new |
| [03_visibility_and_class_methods.rb](03_visibility_and_class_methods.rb) | [03_visibility_and_class_methods.py](03_visibility_and_class_methods.py) | public / private / protected, class methods, operator overloading | new |
| [04_struct_and_data.rb](04_struct_and_data.rb) | [04_struct_and_data.py](04_struct_and_data.py) | Struct and Data (Ruby 3.2+) | new |

Run a lesson and its twin side by side:

```bash
ruby 13_classes_and_objects/01_classes.rb
python 13_classes_and_objects/01_classes.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Constructor | `def initialize` | `def __init__` |
| Instance variable | `@name` | `self.name` |
| Getter / setter | `attr_reader` / `attr_accessor` | `@property` / plain attribute |
| String form | `to_s` / `inspect` | `__str__` / `__repr__` |
| Inherit | `class B < A` | `class B(A):` |
| Call parent | `super` (same args) / `super()` | `super().method()` |
| Class method | `def self.build` | `@classmethod` |
| Private | `private` (enforced) | `_name` (convention) |
| Comparable objects | `include Comparable` + `<=>` | `@total_ordering` + `__lt__` |
| Record type | `Struct.new(:x, :y)` | `@dataclass` |
| Immutable record | `Data.define(:x, :y)` | `@dataclass(frozen=True)` |

## Watch out

- Instance variables are always private in Ruby; you expose them with `attr_*`. In Python every attribute is public.
- Bare `super` passes the same arguments the current method received. `super()` passes none.
- `@@class_variables` are shared with subclasses and are usually a mistake; prefer an instance variable on the class itself.

## Exercises

1. Write a `Stack` class with `push`, `pop`, `peek`, `empty?` and a useful `inspect`.
2. Model `Employee < Person` and `Manager < Employee` with a `salary` that each level overrides with `super`.
3. Make a `Money` value object with `Data.define` that supports `+` and `<=>`.
