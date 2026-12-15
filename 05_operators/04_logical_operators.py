"""Lesson 05.04 - Logical operators (Python twin of 04_logical_operators.rb).

Python uses the words and/or/not with NORMAL precedence; there is no && or ||.
"""


def main() -> None:
    # --- 1. and/or return one of their operands ---
    print(f"None or 'default' => {None or 'default'!r}")
    print(f"'a' and 'b' => {'a' and 'b'!r}")
    print(f"not None => {not None}, bool('text') => {bool('text')}")

    # --- 2. Short-circuiting ---
    calls: list[str] = []
    _ = False and calls.append("never")
    _ = True or calls.append("never")
    print(f"calls made: {calls}")

    # --- 3. No precedence trap: assignment is a statement ---
    result = True and False
    print(f"result = True and False -> result is {result}")

    # --- 4. Control flow is written with if ---
    value = None
    if not value:
        print("value was None")

    # --- 5. Conditional expression; no safe navigation operator ---
    age = 20
    print("adult" if age >= 18 else "minor")
    text = None
    print(f"len(text) if text is not None else None => {len(text) if text is not None else None}")


if __name__ == "__main__":
    main()
