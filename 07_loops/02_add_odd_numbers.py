"""Lesson 07.02 - Sum of odd numbers (Python twin of 02_add_odd_numbers.rb)."""

import sys


def sum_odd_for(limit: int) -> int:
    total = 0
    for i in range(1, limit + 1):
        if i % 2 == 1:
            total += i
    return total


def sum_odd(limit: int) -> int:
    return sum(range(1, limit + 1, 2))


def sum_odd_formula(limit: int) -> int:
    return ((limit + 1) // 2) ** 2


def main(args: list[str]) -> None:
    n = int(args[0]) if args else 10
    print(f"The sum of odd numbers up to {n} is {sum_odd_for(n)}")
    print(f"range: {sum_odd(n)}, formula: {sum_odd_formula(n) if n > 0 else 0}")
    # Python's loop variable also leaks after the loop, exactly like Ruby's for
    for leaked in range(1, 4):
        pass
    print(f"after the for loop, leaked = {leaked}")


if __name__ == "__main__":
    main(sys.argv[1:])
