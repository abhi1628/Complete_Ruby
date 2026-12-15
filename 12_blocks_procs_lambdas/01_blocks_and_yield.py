"""Lesson 12.01 - Blocks -> callables and context managers (Python twin).

Python has no blocks. Pass a function, or use 'with' for setup/teardown.
"""

import time
from collections.abc import Callable, Iterator
from contextlib import contextmanager


def twice(fn: Callable[[], None]) -> None:
    fn()
    fn()


def map_numbers(numbers: list[int], fn: Callable[[int], int]) -> list[int]:
    return [fn(n) for n in numbers]


def greet(name: str, fn: Callable[[str], str] | None = None) -> str:
    text = f"Hello, {name}"
    return fn(text) if fn else text


@contextmanager
def timed(label: str) -> Iterator[None]:
    start = time.perf_counter()
    yield  # Python's yield inside @contextmanager hands control to the with-body
    print(f"{label} took {(time.perf_counter() - start) * 1000:.2f} ms")


def main() -> None:
    twice(lambda: print("Ruby!"))
    print(map_numbers([1, 2, 3], lambda n: n * n))
    print(greet("Matz"))
    print(greet("Guido", str.upper))
    with timed("sum of 1..1_000_000"):
        total = sum(range(1, 1_000_001))
    print(f"total={total}")
    for n in [1, 2]:  # multi-line "blocks" are just loop bodies
        print(f"loop body got {n}")


if __name__ == "__main__":
    main()
