# Ruby vs Python cheatsheet

One page of everyday translations. Each topic folder has a longer table and runnable twins.

## Basics

| | Ruby | Python |
|---|---|---|
| Print | `puts x` / `print x` / `p x` | `print(x)` / `print(x, end="")` / `print(repr(x))` |
| Comment | `# ...`, `=begin ... =end` | `# ...`, docstrings |
| Variable | `name = 'Ruby'` | `name = "Ruby"` |
| Constant | `MAX = 10` (warns if reassigned) | `MAX = 10` (convention) |
| Null | `nil` | `None` |
| Falsy | `nil`, `false` only | `None`, `False`, `0`, `""`, `[]`, `{}` ... |
| Type | `x.class`, `x.is_a?(String)` | `type(x)`, `isinstance(x, str)` |
| Parse int | `Integer('42')`, `'42'.to_i` | `int("42")` |
| Integer division | `7 / 2 # => 3` | `7 // 2` |
| Power | `2**8` | `2**8` |
| Increment | `i += 1` | `i += 1` |

## Strings

| | Ruby | Python |
|---|---|---|
| Interpolate | `"Hi #{name}"` | `f"Hi {name}"` |
| Multi-line | `<<~TEXT ... TEXT` | `"""..."""` |
| Length | `s.length` | `len(s)` |
| Slice (inclusive end) | `s[2..7]` | `s[2:8]` |
| Slice (exclusive end) | `s[2...7]` | `s[2:7]` |
| Upper / strip / split | `s.upcase`, `s.strip`, `s.split(',')` | `s.upper()`, `s.strip()`, `s.split(",")` |
| Replace | `s.gsub('a', 'b')`, `s.sub(...)` | `s.replace("a", "b")`, `re.sub(...)` |
| Contains | `s.include?('x')` | `"x" in s` |
| Format | `format('%.2f', x)` | `f"{x:.2f}"` |
| Mutate in place | `s << 'x'` (unfrozen copy) | not possible |

## Collections

| | Ruby | Python |
|---|---|---|
| Array / list | `[1, 2, 3]`, `%w[a b]` | `[1, 2, 3]`, `["a", "b"]` |
| Append | `a << 4` | `a.append(4)` |
| Map | `a.map { \|x\| x * 2 }` | `[x * 2 for x in a]` |
| Filter | `a.select(&:even?)` | `[x for x in a if x % 2 == 0]` |
| Reduce | `a.sum`, `a.reduce(:*)` | `sum(a)`, `math.prod(a)` |
| Sort by | `a.sort_by { \|w\| w.size }` | `sorted(a, key=len)` |
| With index | `a.each_with_index` | `enumerate(a)` |
| Hash / dict | `{ name: 'x' }` | `{"name": "x"}` |
| Safe get | `h.fetch(:k, 0)` / `h[:k]` (nil) | `d.get("k", 0)` |
| Count | `a.tally` | `Counter(a)` |
| Group | `a.group_by(&:size)` | `defaultdict(list)` / `itertools.groupby` |
| Set | `Set[1, 2]` | `{1, 2}` |
| Range | `(1..10)`, `(1...10)` | `range(1, 11)`, `range(1, 10)` |

## Control flow

| | Ruby | Python |
|---|---|---|
| Else-if | `elsif` | `elif` |
| If not | `unless ok` | `if not ok:` |
| Modifier | `puts 'x' if ok` | not available |
| Ternary | `ok ? a : b` | `a if ok else b` |
| Switch | `case x when 1..5 then ...` | `match x: case ...:` |
| Pattern match | `case h in {name: String => n}` | `match h: case {"name": str(n)}:` |
| Loop n times | `3.times { }` | `for _ in range(3):` |
| Skip / stop | `next` / `break` | `continue` / `break` |
| Infinite loop | `loop do ... end` | `while True:` |

## Functions and blocks

| | Ruby | Python |
|---|---|---|
| Define | `def add(a, b) = a + b` | `def add(a, b): return a + b` |
| Default / keyword | `def f(a, b = 1, c:, d: 2)` | `def f(a, b=1, *, c, d=2)` |
| Varargs | `*args, **opts` | `*args, **kwargs` |
| Lambda | `->(x) { x + 1 }` | `lambda x: x + 1` |
| Pass behaviour | block + `yield` | pass a function |
| Setup/teardown | method that yields | `with` + context manager |
| Method reference | `method(:puts)`, `&:upcase` | `print`, `str.upper` |
| Memoise | `@cache ||= {}` / `Hash.new { }` | `@functools.cache` |

## Objects

| | Ruby | Python |
|---|---|---|
| Class | `class Dog < Animal` | `class Dog(Animal):` |
| Constructor | `def initialize(name)` | `def __init__(self, name):` |
| Attribute | `@name`, `attr_reader :name` | `self.name`, `@property` |
| To string | `to_s`, `inspect` | `__str__`, `__repr__` |
| Parent call | `super` | `super().method()` |
| Class method | `def self.create` | `@classmethod` |
| Private | `private` (enforced) | `_name` (convention) |
| Mixin | `include Comparable` | multiple inheritance |
| Record | `Struct.new(:x, :y)`, `Data.define(:x, :y)` | `@dataclass`, `@dataclass(frozen=True)` |
| Unknown attribute hook | `method_missing` | `__getattr__` |

## Errors, files, tests

| | Ruby | Python |
|---|---|---|
| Try / catch | `begin ... rescue E => e ... ensure ... end` | `try: ... except E as e: ... finally:` |
| Raise | `raise ArgumentError, 'bad'` | `raise ValueError("bad")` |
| Custom error | `class MyError < StandardError; end` | `class MyError(Exception): pass` |
| Read file | `File.read('a.txt')` | `Path("a.txt").read_text()` |
| JSON | `JSON.parse(s)`, `obj.to_json` | `json.loads(s)`, `json.dumps(obj)` |
| Tests | Minitest: `assert_equal 4, add(2, 2)` | unittest/pytest: `assert add(2, 2) == 4` |
| Packages | RubyGems + Bundler (`Gemfile`) | pip + venv (`requirements.txt`, `pyproject.toml`) |
