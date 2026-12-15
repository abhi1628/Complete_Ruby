"""Lesson 02.01 - Finding the type of a value (Python twin of 01_find_datatype.rb)."""


def type_name(value: object) -> str:
    """Describe a value the way a beginner would say it."""
    match value:
        case bool():  # must come before int: bool is a subclass of int in Python!
            return "boolean"
        case int():
            return "integer"
        case float():
            return "float"
        case str():
            return "string"
        case None:
            return "nil"
        case list():
            return "array"
        case dict():
            return "hash"
        case _:
            return type(value).__name__.lower()


def main() -> None:
    # --- 1. type() is Ruby's .class ---
    a, b = "Ruby!", 123
    print(f"The datatype of {a!r} is {type(a).__name__}")
    print(f"The datatype of {b!r} is {type(b).__name__}")

    # --- 2. type(x) is C (exact) vs isinstance (class or ancestor) ---
    print(f"type('Ruby') is str          -> {type('Ruby') is str}")
    print(f"isinstance(123, (int, float)) -> {isinstance(123, (int, float))}")

    # --- 3. hasattr is Ruby's respond_to? ---
    print(f"hasattr('abc', 'upper')      -> {hasattr('abc', 'upper')}")

    # --- 4. Everything is an object in Python too ---
    for v in [42, 3.14, "hi", None, True, [1], {"a": 1}, range(1, 4)]:
        print(f"{v!r:<12} -> {type_name(v)} ({type(v).__name__})")

    # --- 5. __mro__ is Ruby's ancestors ---
    print(f"bool.__mro__: {[c.__name__ for c in bool.__mro__]}")


if __name__ == "__main__":
    main()
