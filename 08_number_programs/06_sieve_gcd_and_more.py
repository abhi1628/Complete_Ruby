"""Lesson 08.06 - Sieve, GCD/LCM, Armstrong and perfect numbers (Python twin)."""

import math


def sieve(limit: int) -> list[int]:
    if limit < 2:
        return []
    is_prime = [True] * (limit + 1)
    is_prime[0] = is_prime[1] = False
    for i in range(2, math.isqrt(limit) + 1):
        if is_prime[i]:
            is_prime[i * i :: i] = [False] * len(range(i * i, limit + 1, i))
    return [i for i, p in enumerate(is_prime) if p]


def gcd(a: int, b: int) -> int:
    return abs(a) if b == 0 else gcd(b, a % b)


def armstrong(n: int) -> bool:
    digits = [int(d) for d in str(n)]
    return sum(d ** len(digits) for d in digits) == n


def divisor_sum(n: int) -> int:
    """Sum of proper divisors, using divisor pairs (d, n // d) up to sqrt(n)."""
    total = 0
    for d in range(1, math.isqrt(n) + 1):
        if n % d == 0:
            pair = n // d
            total += d if pair == d or d == 1 else d + pair
    return total


def perfect(n: int) -> bool:
    return n > 1 and divisor_sum(n) == n


def main() -> None:
    print(f"sieve(60): {sieve(60)}")
    print(f"gcd(84, 36) = {gcd(84, 36)}  math.gcd: {math.gcd(84, 36)}  math.lcm: {math.lcm(84, 36)}")
    print(f"Armstrong numbers < 1000: {[n for n in range(1, 1000) if armstrong(n)]}")
    print(f"Perfect numbers < 10000: {[n for n in range(1, 10000) if perfect(n)]}")
    print(f"Binary of 42: {42:b}, bits set: {(42).bit_count()}, bit_length: {(42).bit_length()}")


if __name__ == "__main__":
    main()
