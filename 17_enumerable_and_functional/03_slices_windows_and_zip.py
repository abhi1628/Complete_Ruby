"""Lesson 17.03 - Chunks, windows, zip and combinatorics (Python twin)."""

from itertools import combinations, cycle, islice, pairwise, permutations, product


def windows(seq: list, n: int) -> list[list]:
    return [seq[i : i + n] for i in range(len(seq) - n + 1)]


def moving_average(values: list[float], window: int) -> list[float]:
    return [round(sum(w) / window, 2) for w in windows(values, window)]


def main() -> None:
    temps = [21, 23, 26, 24, 22, 27, 30]
    print(f"chunks(3):  {[temps[i : i + 3] for i in range(0, len(temps), 3)]}")
    print(f"windows(3): {windows(temps, 3)}")
    print(f"moving average: {moving_average(temps, 3)}")
    print(f"day-to-day change: {[b - a for a, b in pairwise(temps)]}")
    days = ["Mon", "Tue", "Wed"]
    print(f"zip: {list(zip(days, temps))}")  # zip stops at the SHORTER (Ruby pads with nil)
    print(f"zip to dict: {dict(zip(days, temps))}")
    print(f"transpose: {[list(col) for col in zip(*[[1, 2, 3], [4, 5, 6]])]}")
    print(f"product: {[''.join(p) for p in product(['S', 'M'], ['red', 'blue'])]}")
    print(f"combinations(2): {[''.join(c) for c in combinations('abc', 2)]}")
    print(f"permutations(2): {len(list(permutations('abc', 2)))}")
    print(f"cycle: {list(islice(cycle([1, 2]), 5))}")
    print(f"enumerate(start=1): {[f'{i}-{d}' for i, d in enumerate(days, 1)]}")


if __name__ == "__main__":
    main()
