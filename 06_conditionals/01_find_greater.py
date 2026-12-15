"""Lesson 06.01 - Finding the greater of two numbers (Python twin)."""

import sys


def compare_numbers(n1: int, n2: int) -> str:
    if n1 > n2:
        return f"{n1} is greater than {n2}"
    elif n1 < n2:
        return f"{n2} is greater than {n1}"
    else:
        return "Both numbers are equal"


def main(args: list[str]) -> None:
    n1 = int(args[0]) if len(args) > 0 else 8
    n2 = int(args[1]) if len(args) > 1 else 3
    # --- 1. if / elif / else ---
    print(compare_numbers(n1, n2))
    # --- 2. if is a statement; the conditional EXPRESSION is a if cond else b ---
    bigger = n1 if n1 >= n2 else n2
    print(f"bigger = {bigger}")
    # --- 3. Built-ins ---
    print(f"max(n1, n2) = {max(n1, n2)}, (min, max) = {(min([4, 9, 2]), max([4, 9, 2]))}")
    # --- 4. (a > b) - (a < b) is the classic <=> replacement ---
    print(f"n1 is {['smaller', 'equal', 'greater'][(n1 > n2) - (n1 < n2) + 1]}")


if __name__ == "__main__":
    main(sys.argv[1:])
