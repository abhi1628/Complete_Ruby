"""Lesson 07.05 - Multiplication table (Python twin of 05_multiplication_table.rb)."""

import sys


def table_rows(num: int, upto: int) -> list[str]:
    return [f"{num} x {i} = {num * i}" for i in range(1, upto + 1)]


def grid(size: int) -> list[str]:
    width = len(str(size * size)) + 1
    return ["".join(str(r * c).rjust(width) for c in range(1, size + 1)) for r in range(1, size + 1)]


def main(args: list[str]) -> None:
    num = int(args[0]) if len(args) > 0 else 7
    upto = int(args[1]) if len(args) > 1 else 10
    print(*table_rows(num, upto), sep="\n")
    print()
    print(*grid(5), sep="\n")


if __name__ == "__main__":
    main(sys.argv[1:])
