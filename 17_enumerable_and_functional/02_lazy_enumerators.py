"""Lesson 17.02 - Generators and itertools (Python twin of 02_lazy_enumerators.rb).

Python generators and iterators are lazy by default.
"""

from collections.abc import Iterator
from itertools import count, islice


def primes() -> Iterator[int]:
    found: list[int] = []
    for n in count(2):
        if any(n % p == 0 for p in found):
            continue
        found.append(n)
        yield n


def even_triangulars(how_many: int) -> list[int]:
    triangulars = (n * (n + 1) // 2 for n in count(1))
    return list(islice((t for t in triangulars if t % 2 == 0), how_many))


def runs(numbers: list[int]) -> list[list[int]]:
    out: list[list[int]] = []
    for n in numbers:
        if out and n == out[-1][-1] + 1:
            out[-1].append(n)
        else:
            out.append([n])
    return out


def produce(seed: int, fn) -> Iterator[int]:
    while True:
        yield seed
        seed = fn(seed)


def main() -> None:
    print(f"first 10 primes: {list(islice(primes(), 10))}")
    print(f"even triangular numbers: {even_triangulars(6)}")
    squares = (n * n for n in count(1))
    print(f"squares > 500, first 3: {list(islice((s for s in squares if s > 500), 3))}")
    it = iter(["a", "b", "c"])
    print(f"next: {next(it)}, {next(it)}, {next(it)}")
    try:
        next(it)
    except StopIteration:
        print("StopIteration raised at the end")
    print(f"runs: {runs([1, 2, 3, 7, 8, 10])}")
    print(f"produce: {list(islice(produce(1, lambda x: x * 3), 5))}")


if __name__ == "__main__":
    main()
