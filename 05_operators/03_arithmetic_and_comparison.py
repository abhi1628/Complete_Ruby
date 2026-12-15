"""Lesson 05.03 - Arithmetic, comparison and ranges (Python twin)."""

import operator
import re


def main() -> None:
    a, b = 17, 5
    # --- 1. Arithmetic: // for integer division ---
    print(f"a + b = {a + b}, a - b = {a - b}, a * b = {a * b}")
    print(f"a // b = {a // b}, a % b = {a % b}, a ** 2 = {a**2}, divmod(a, b) = {divmod(a, b)}")
    # --- 2. Compound assignment (no ++ either) ---
    x = 10
    x += 5
    x *= 2
    print(f"x = {x}")
    # --- 3. Comparison: no <=>, but chained comparisons! ---
    print(f"a > b: {a > b}, a == 17: {a == 17}, 10 <= a <= 20: {10 <= a <= 20}")
    print(f"clamp: {max(1, min(a, 10))}")
    # --- 4. range() excludes the end (Ruby 1...11) ---
    r = range(1, 11)
    print(f"5 in r: {5 in r}, sum(r): {sum(r)}, len(range(1, 10)): {len(range(1, 10))}")
    print(f"list(range(1, 11, 3)): {list(range(1, 11, 3))}, letters: {[chr(c) for c in range(ord('a'), ord('e') + 1)]}")
    # --- 5. No ===; use 'in', isinstance and re.search explicitly ---
    print(
        f"5 in range(1, 11): {5 in range(1, 11)}, isinstance(5, int): {isinstance(5, int)}, "
        f"re.search: {bool(re.search('ru', 'ruby'))}"
    )
    # --- 6. Operators map to dunder methods / the operator module ---
    print(f"(5).__add__(3) = {(5).__add__(3)}, operator.mul(5, 3) = {operator.mul(5, 3)}")


if __name__ == "__main__":
    main()
