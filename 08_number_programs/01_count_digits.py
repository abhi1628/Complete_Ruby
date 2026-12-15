"""Lesson 08.01 - Counting digits (Python twin of 01_count_digits.rb)."""

import sys


def count_digits(num: int) -> int:
    num = abs(num)
    if num == 0:
        return 1
    count = 0
    while num > 0:
        count += 1
        num //= 10
    return count


def main(args: list[str]) -> None:
    num = int(args[0]) if args else -90210
    print(f"The count is: {count_digits(num)}")
    print(f"len(str(abs(num))): {len(str(abs(num)))}")


if __name__ == "__main__":
    main(sys.argv[1:])
