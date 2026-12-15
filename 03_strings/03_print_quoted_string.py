"""Lesson 03.03 - Printing quotes inside strings (Python twin)."""


def main() -> None:
    # --- 1. Escape the quote ---
    str1 = '"Hello World"'
    print(f"String is: {str1}")

    # --- 2. Use the other quote type ---
    str2 = '"Hello World"'
    print(f"String is: {str2}")

    # --- 3. Triple quotes hold both kinds ---
    str3 = """"Hello" and 'World'"""
    print(f"String is: {str3}")

    # --- 4. repr / !r adds quotes for you ---
    print(f"String is: {'Hello World'!r}")

    # --- 5. Multi-line text with both quote kinds ---
    print("""She said "Ruby's great" and he said 'Python too'.""")


if __name__ == "__main__":
    main()
