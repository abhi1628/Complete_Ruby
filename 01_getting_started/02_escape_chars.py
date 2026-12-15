"""Lesson 01.02 - Escape characters (Python twin of 02_escape_chars.rb)."""


def main() -> None:
    # --- 1. Common escapes work in BOTH quote styles in Python ---
    print("Hello\tworld")
    print("Hello\b\b\b world")
    print("Hello\rworld")
    print("1:Hello\n2:World")

    # --- 2. Python's raw strings (r"...") play the role of Ruby's single quotes ---
    print(r"Hello\tworld")
    print("It's a single-quoted string")

    # --- 3. Unicode escapes: \u for 4 hex digits, \U for 8 ---
    print("Ruby ❤ Python  \U0001f48e")

    # --- 4. repr() shows the escapes, like Ruby's p / inspect ---
    print(repr("Hello\tworld\n"))


if __name__ == "__main__":
    main()
