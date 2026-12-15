"""Lesson 08.04 - Prime check with a flag (Python twin of 04_prime_with_flag.rb)."""

import math
import sys


def factor_pairs(num: int) -> list[tuple[int, int]]:
    if num < 2:
        return []
    return [(i, num // i) for i in range(2, math.isqrt(num) + 1) if num % i == 0]


def prime_with_flag(num: int) -> bool:
    if num < 2:
        return False
    is_prime = True
    for i in range(2, math.isqrt(num) + 1):
        if num % i == 0:
            is_prime = False
            break
    return is_prime


def main(args: list[str]) -> None:
    num = int(args[0]) if args else 36
    if num < 2:
        print("Number should be greater than 1.")
        return
    for i, j in factor_pairs(num):
        print(f"{i} x {j} = {num}")
    print(f"{num} is prime." if prime_with_flag(num) else f"Hence {num} is not prime.")


if __name__ == "__main__":
    main(sys.argv[1:])
