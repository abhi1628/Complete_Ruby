"""Lesson 08.02 - Sum of digits (Python twin of 02_sum_of_digits.rb).

Python's // floors too, so the original Ruby bug would hang in Python as well.
"""

import sys


def sum_of_digits(n: int) -> int:
    n = abs(n)
    sod = 0
    while n != 0:
        sod += n % 10
        n //= 10
    return sod


def digital_root(n: int) -> int:
    while abs(n) > 9:
        n = sum_of_digits(n)
    return abs(n)


def main(args: list[str]) -> None:
    n = int(args[0]) if args else 9875
    print(f"The sum is: {sum_of_digits(n)}")
    print(f"sum(map(int, str(abs(n)))): {sum(map(int, str(abs(n))))}")
    print(f"Digital root: {digital_root(n)}")
    print(f"Same trap in Python: -1 // 10 = {-1 // 10}, -1 % 10 = {-1 % 10}")


if __name__ == "__main__":
    main(sys.argv[1:])
