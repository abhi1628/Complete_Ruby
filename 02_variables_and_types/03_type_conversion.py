"""Lesson 02.03 - Converting between types (Python twin of 03_type_conversion.rb).

Python only has the strict family: int(), float(), str() raise ValueError on bad input.
"""


def parse_int(text: object) -> int | None:
    """Parse text into an int, or return None when it is not a whole number."""
    try:
        return int(str(text).strip()) if text is not None else None
    except ValueError:
        return None


def main() -> None:
    # --- 1. No lenient to_i: int("42abc") raises ---
    for s in ["42", "42abc", "abc", "3.99"]:
        print(f"parse_int({s!r}) => {parse_int(s)}")

    # --- 2. Strict conversion ---
    try:
        int("42abc")
    except ValueError as e:
        print(f"int('42abc') raised ValueError: {e}")
    print(f"int('0x1F', 0) => {int('0x1F', 0)}   int('101', 2) => {int('101', 2)}")

    # --- 3. Same helper as the Ruby version ---
    for s in ["12", " 7 ", "x", None]:
        print(f"parse_int({s!r}) => {parse_int(s)}")

    # --- 4. Floats and strings ---
    print(f"float('3.5') => {float('3.5')}   float('1e3') => {float('1e3')}   str(42) => {str(42)!r}")
    print(f"int(3.99) => {int(3.99)} (truncates)   round(3.99) => {round(3.99)}")

    # --- 5. Collections ---
    print(f"list(range(1, 5)) => {list(range(1, 5))}   list({{'a': 1}}.items()) => {list({'a': 1}.items())}")
    print(f"dict([('k', 2)]) => {dict([('k', 2)])}")


if __name__ == "__main__":
    main()
