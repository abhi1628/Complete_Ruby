"""Lesson 07.03 - Factorial with a for loop (Python twin of 03_factorial_for.rb)."""

import math
import sys
from functools import reduce
from operator import mul


def factorial_for(n: int) -> int:
    if n < 0:
        raise ValueError("factorial is not defined for negative numbers")
    f = 1
    for i in range(1, n + 1):
        f *= i
    return f


def main(args: list[str]) -> None:
    n = int(args[0]) if args else 20
    try:
        print(f"The factorial of {n} is {factorial_for(n)}")
    except ValueError as e:
        print(f"Error: {e}", file=sys.stderr)
        return
    print(f"Using reduce: {reduce(mul, range(1, n + 1), 1)}  math.factorial: {math.factorial(n)}")
    print(f"30! has {len(str(factorial_for(30)))} digits (ints never overflow)")


if __name__ == "__main__":
    main(sys.argv[1:])
