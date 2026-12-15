"""Lesson 11.01 - Defining functions (Python twin of 01_defining_methods.rb).

Python needs an explicit 'return'; without one a function returns None.
"""

import inspect


def square(n: int) -> int:
    return n * n


def cube(n: int) -> int:
    return n**3


def is_adult(age: int) -> bool:  # no ? in names; use an is_ prefix
    return age >= 18


def shout(words: list[str]) -> None:
    """Python can't mutate a str, so this mutates a list in place (convention: return None)."""
    words[:] = [w.upper() + "!" for w in words]


def safe_divide(a: float, b: float) -> float | None:
    if b == 0:
        return None
    return a / b


def stats(numbers: list[int]) -> tuple[int, int, int]:
    return min(numbers), max(numbers), sum(numbers)


def main() -> None:
    print(f"square(7)={square(7)} cube(3)={cube(3)} is_adult(17)={is_adult(17)}")
    words = ["hello"]
    shout(words)
    print(f"after shout: {words}")
    print(f"safe_divide(1, 0)={safe_divide(1, 0)} safe_divide(7, 2)={safe_divide(7, 2)}")
    lo, hi, total = stats([4, 8, 1])
    print(f"lo={lo} hi={hi} total={total}")
    # Parentheses are required to call; functions are first-class objects
    print(f"parameters={list(inspect.signature(square).parameters)} map={list(map(square, [1, 2, 3]))}")


if __name__ == "__main__":
    main()
