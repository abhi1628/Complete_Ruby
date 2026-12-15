"""Lesson 02.02 - Numbers (Python twin of 02_numbers.rb)."""

import math
from fractions import Fraction


def main() -> None:
    # --- 1. / is ALWAYS true division in Python 3; // is Ruby's integer / ---
    print(f"7 // 2  = {7 // 2}")
    print(f"-7 // 2 = {-7 // 2}")
    print(f"7 % 3   = {7 % 3},  -7 % 3 = {-7 % 3}")
    print(f"7 / 2   = {7 / 2}")

    # --- 2. ints are arbitrary precision ---
    print(f"2**100 = {2**100}")
    print(f"Underscores for readability: {1_000_000}")

    # --- 3. floats ---
    print(f"0.1 + 0.2 = {0.1 + 0.2}")
    print(f"round(0.1 + 0.2, 2) = {round(0.1 + 0.2, 2)}")

    # --- 4. Fraction is Ruby's Rational (no literal syntax) ---
    third = Fraction(1, 3)
    print(f"1/3 + 1/3 + 1/3 = {third + third + third}")
    print(f"Fraction('0.1') + Fraction('0.2') = {Fraction('0.1') + Fraction('0.2')}")

    # --- 5. complex uses j instead of i ---
    z = 3 + 4j
    print(f"z = {z}, |z| = {abs(z)}")

    # --- 6. Numeric helpers are functions, not methods ---
    print(f"abs(-5)={abs(-5)}  divmod(10, 3)={divmod(10, 3)}  floor={math.floor(3.7)}  ceil={math.ceil(3.2)}")
    print(f"12 % 2 == 0 -> {12 % 2 == 0}  bin(255)={bin(255)}  int('ff', 16)={int('ff', 16)}")
    print(f"math.isqrt(50)={math.isqrt(50)}  math.sqrt(50)={round(math.sqrt(50), 4)}")


if __name__ == "__main__":
    main()
