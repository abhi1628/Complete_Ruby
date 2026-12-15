"""Lesson 08.05 - Prime check with an early return (Python twin)."""

import math
import sys


def prime(num: int) -> bool:
    if num < 2:
        return False
    for i in range(2, math.isqrt(num) + 1):
        if num % i == 0:
            return False
    return True


def prime_short(num: int) -> bool:
    return num > 1 and not any(num % i == 0 for i in range(2, math.isqrt(num) + 1))


def main(args: list[str]) -> None:
    n = int(args[0]) if args else 97
    print(f"{n} is prime: {prime(n)}")
    print(f"Primes below 50: {' '.join(str(i) for i in range(1, 50) if prime_short(i))}")


if __name__ == "__main__":
    main(sys.argv[1:])
