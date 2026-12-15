"""Lesson 12.02 - Lambdas and functions as values (Python twin)."""

from functools import partial, reduce
from operator import methodcaller


def compose_all(*fns):
    return reduce(lambda f, g: lambda x: g(f(x)), fns)


def main() -> None:
    # --- 1. Python's lambda is a single expression only ---
    square = lambda x: x * x  # noqa: E731 (assigned here for teaching)
    add = lambda a, b: a + b  # noqa: E731
    print(square(4), add(2, 3))
    # --- 2. All Python callables are strict about arity (like Ruby lambdas) ---
    try:
        square(1, 2)  # type: ignore[call-arg]
    except TypeError as e:
        print(f"strict: {e}")
    # --- 3. No proc-style non-local return in Python ---
    # --- 4. Composition and partial application ---
    inc = lambda x: x + 1  # noqa: E731
    double = lambda x: x * 2  # noqa: E731
    print(f"double(inc(3))={double(inc(3))} inc(double(3))={inc(double(3))}")
    print(f"compose_all={compose_all(inc, double, square)(1)}")
    add3 = lambda a, b, c: a + b + c  # noqa: E731
    print(f"partial: {partial(add3, 1, 2)(3)}")
    # --- 5. methodcaller / unbound methods replace &:method ---
    print(list(map(str.upper, ["a", "b"])), list(map(methodcaller("upper"), ["a", "b"])))
    print(list(map(square, [1, 2, 3])))


if __name__ == "__main__":
    main()
