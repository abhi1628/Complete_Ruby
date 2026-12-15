# 18 · Metaprogramming

Code that writes code: `send`, introspection, `define_method`, `method_missing`, `respond_to_missing?` and refinements.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_send_and_introspection.rb](01_send_and_introspection.rb) | [01_send_and_introspection.py](01_send_and_introspection.py) | send, respond_to? and introspection | new |
| [02_define_method.rb](02_define_method.rb) | [02_define_method.py](02_define_method.py) | Generating methods with define_method | new |
| [03_method_missing.rb](03_method_missing.rb) | [03_method_missing.py](03_method_missing.py) | method_missing, respond_to_missing? and open classes | new |

Run a lesson and its twin side by side:

```bash
ruby 18_metaprogramming/01_send_and_introspection.rb
python 18_metaprogramming/01_send_and_introspection.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Call by name | `obj.public_send(:add, 1, 2)` | `getattr(obj, 'add')(1, 2)` |
| Has method? | `respond_to?(:x)` | `hasattr(obj, 'x')` |
| List methods | `public_instance_methods(false)` | `inspect.getmembers` |
| Generate methods | `define_method` | `setattr(Class, name, fn)` |
| Unknown method hook | `method_missing` | `__getattr__` |
| Attribute macro | `def self.my_attr(name)` | descriptor class |
| Patch built-ins | refinements (scoped) | not possible for `str`, `int` |

## Watch out

- Always pair `method_missing` with `respond_to_missing?` and call `super` for names you don't handle.
- `public_send` respects `private`; `send` doesn't. Prefer `public_send` with user input.
- Refinements change a core class only in files that say `using`, unlike global monkey patching.

## Exercises

1. Write `attr_with_history :name` that keeps a list of previous values.
2. Build a `Recorder` object that records every method called on it with `method_missing`, then replays them on a real object.
3. Generate `celsius_to_x` methods for kelvin and fahrenheit with `define_method`.
