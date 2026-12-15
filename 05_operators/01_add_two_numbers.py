"""Lesson 05.01 - Adding two numbers (Python twin of 01_add_two_numbers.rb)."""

import sys


def add(a, b):
    return a + b


def main(args: list[str]) -> None:
    raw1 = args[0] if len(args) > 0 else "12"
    raw2 = args[1] if len(args) > 1 else "30"

    # --- 1. int() is strict like Ruby's Integer() ---
    try:
        num1, num2 = int(raw1), int(raw2)
    except ValueError:
        print(f"Please pass two whole numbers, got {raw1!r} and {raw2!r}", file=sys.stderr)
        return
    print(f"The result is: {add(num1, num2)}")

    # --- 2. There is no lenient to_i in Python ---
    print("Python has no to_i: int('12abc') raises ValueError")

    # --- 3. Duck typing works the same way; + calls __add__ ---
    print(f"add(1.5, 2.25) = {add(1.5, 2.25)}")
    print(f"add('Ruby', 'ist') = {add('Ruby', 'ist')}  ('Ruby'.__add__('ist'))")


if __name__ == "__main__":
    main(sys.argv[1:])
