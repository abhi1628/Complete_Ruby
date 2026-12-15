"""Lesson 07.01 - Sum of even numbers (Python twin of 01_add_even_numbers.rb)."""

import sys


def sum_even_while(limit: int) -> int:
    total = 0
    i = 1
    while i <= limit:
        if i % 2 == 0:
            total += i
        i += 1
    return total


def sum_even(limit: int) -> int:
    return sum(range(2, limit + 1, 2))


def sum_even_formula(limit: int) -> int:
    k = max(limit, 0) // 2
    return k * (k + 1)


def main(args: list[str]) -> None:
    num = int(args[0]) if args else 10
    print(f"The sum of even numbers up to {num} is {sum_even_while(num)}")
    print(
        f"range: {sum_even(num)}, comprehension: {sum(i for i in range(1, num + 1) if i % 2 == 0)}, "
        f"formula: {sum_even_formula(num)}"
    )


if __name__ == "__main__":
    main(sys.argv[1:])
