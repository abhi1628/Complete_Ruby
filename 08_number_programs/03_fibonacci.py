"""Lesson 08.03 - Fibonacci series (Python twin of 03_fibonacci.rb)."""

import sys
from functools import cache


def fibonacci(first: int, second: int, terms: int) -> list[int]:
    series = []
    a, b = first, second
    for _ in range(terms):
        series.append(a)
        a, b = b, a + b
    return series


@cache  # Python's memoisation decorator; Ruby used Hash.new with a block
def fib(n: int) -> int:
    return n if n < 2 else fib(n - 1) + fib(n - 2)


def main(args: list[str]) -> None:
    a = int(args[0]) if len(args) > 0 else 0
    b = int(args[1]) if len(args) > 1 else 1
    n = int(args[2]) if len(args) > 2 else 10
    print(f"The Fibonacci series of the first {n} terms is:")
    print(", ".join(map(str, fibonacci(a, b, n))))
    print(f"fib(90) = {fib(90)} (memoised)")


if __name__ == "__main__":
    main(sys.argv[1:])
