"""Lesson 07.06 - Iterators (Python twin of 06_iterators.rb).

Python loops with 'for x in iterable' plus helper functions; generators replace Enumerator.
"""

from itertools import count, islice


def fib():
    a, b = 0, 1
    while True:
        yield a
        a, b = b, a + b


def main() -> None:
    # --- 1. range(n) is n.times ---
    print("  ".join(f"times {i}" for i in range(3)))
    # --- 2. range with step; floats need a helper (no float step in range) ---
    print(*range(1, 5), *range(5, 0, -1), *(x / 4 for x in range(5)))
    # --- 3. enumerate(start=1) ---
    for i, lang in enumerate(["ruby", "python", "go"], start=1):
        print(f"{i}. {lang}")
    # --- 4. dict.items() ---
    for lang, year in {"ruby": 1995, "python": 1991}.items():
        print(f"{lang} appeared in {year}")
    # --- 5. Generator expressions chain like enumerators ---
    print([ch * (i + 1) for i, ch in enumerate("abc")])
    # --- 6. A generator function is Ruby's Enumerator.new ---
    print(f"first 10 Fibonacci: {list(islice(fib(), 10))}")
    print(f"itertools.count is an infinite step: {list(islice(count(0, 5), 4))}")


if __name__ == "__main__":
    main()
