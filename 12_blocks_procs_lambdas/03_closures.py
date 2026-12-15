"""Lesson 12.03 - Closures (Python twin of 03_closures.rb).

To REBIND an outer variable from an inner function Python needs 'nonlocal'.
"""

from collections.abc import Callable
from functools import cache


def make_counter(start: int = 0) -> Callable[[], int]:
    count = start

    def counter() -> int:
        nonlocal count
        count += 1
        return count

    return counter


def make_multiplier(factor: int) -> Callable[[int], int]:
    return lambda x: x * factor


def main() -> None:
    counter = make_counter()
    for _ in range(3):
        counter()
    print(f"counter after 3 calls: {counter()}")
    print(f"independent counter: {make_counter(100)()}")
    print(f"triple(7)={make_multiplier(3)(7)}")
    calls = 0

    @cache
    def slow_square(x: int) -> int:
        nonlocal calls
        calls += 1
        return x * x

    for _ in range(4):
        slow_square(9)
    print(f"memoized result={slow_square(9)}, real calls={calls}")
    total = 0
    for n in [1, 2, 3]:  # loops don't create a scope in Python
        total += n
    print(f"total={total}")


if __name__ == "__main__":
    main()
