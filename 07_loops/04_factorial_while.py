"""Lesson 07.04 - Factorial with while and recursion (Python twin).

Python has no 'until'; write 'while not ...'.
"""

import sys


def factorial_while(num: int) -> int:
    if num < 0:
        raise ValueError("factorial is not defined for negative numbers")
    fact = 1
    i = 1
    while i <= num:
        fact *= i
        i += 1
    return fact


def factorial_until(num: int) -> int:
    fact = 1
    while not num <= 1:
        fact *= num
        num -= 1
    return fact


def factorial_recursive(num: int) -> int:
    return 1 if num <= 1 else num * factorial_recursive(num - 1)


def main(args: list[str]) -> None:
    num = int(args[0]) if args else 10
    try:
        print(f"The factorial of {num} is: {factorial_while(num)}")
    except ValueError as e:
        print(f"Error: {e}", file=sys.stderr)
        return
    print(f"while-not: {factorial_until(num)}, recursive: {factorial_recursive(num)}")


if __name__ == "__main__":
    main(sys.argv[1:])
