"""Lesson 03.05 - String interpolation (Python twin of 05_interpolation.rb)."""

import sys


def product_line(a: int, b: int) -> str:
    return f"{a} * {b} = {a * b}"


def main(args: list[str]) -> None:
    a = int(args[0]) if len(args) > 0 else 6
    b = int(args[1]) if len(args) > 1 else 7

    # --- 1. Any expression goes inside {} ---
    print("The product of")
    print(product_line(a, b))

    # --- 2. Variables ---
    lang = "Ruby"
    print(f"Learning {lang} is fun")

    # --- 3. Method calls and conditionals ---
    print(f"{lang.upper()} has {len(lang)} letters and is {'long' if len(lang) > 3 else 'short'}")

    # --- 4. str() is called automatically; note None prints as 'None' (Ruby: '') ---
    print(f"List: {[1, 2]}, None: '{None}'")

    # --- Bonus: = specifier for debugging (Ruby has no equivalent) ---
    print(f"{a=}, {b=}")


if __name__ == "__main__":
    main(sys.argv[1:])
