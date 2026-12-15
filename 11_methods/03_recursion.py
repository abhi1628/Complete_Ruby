"""Lesson 11.03 - Recursion (Python twin of 03_recursion.rb)."""

import sys


def power(base: int, exp: int) -> int:
    return 1 if exp == 0 else base * power(base, exp - 1)


def flatten_deep(items: list) -> list:
    return [y for x in items for y in (flatten_deep(x) if isinstance(x, list) else [x])]


def permutations(items: list) -> list[list]:
    if len(items) <= 1:
        return [items]
    return [[x, *rest] for x in items for rest in permutations([i for i in items if i != x])]


def binary_search(sorted_items: list[int], target: int, low: int = 0, high: int | None = None) -> int | None:
    if high is None:
        high = len(sorted_items) - 1
    if low > high:
        return None
    mid = (low + high) // 2
    if sorted_items[mid] == target:
        return mid
    if sorted_items[mid] > target:
        return binary_search(sorted_items, target, low, mid - 1)
    return binary_search(sorted_items, target, mid + 1, high)


def hanoi(n: int, src: str = "A", dst: str = "C", via: str = "B", moves: list[str] | None = None) -> list[str]:
    moves = [] if moves is None else moves  # never use a mutable default argument!
    if n == 0:
        return moves
    hanoi(n - 1, src, via, dst, moves)
    moves.append(f"{src}->{dst}")
    hanoi(n - 1, via, dst, src, moves)
    return moves


def main() -> None:
    print(f"power(2, 10)={power(2, 10)}")
    print(f"flatten_deep={flatten_deep([1, [2, [3, [4]]]])}")
    print(f"permutations(abc)={[''.join(p) for p in permutations(list('abc'))]}")
    print(f"binary_search={binary_search([1, 3, 5, 7, 9, 11], 7)}")
    print(f"hanoi(3)={' '.join(hanoi(3))}")
    print(f"Python's recursion limit: {sys.getrecursionlimit()} (RecursionError beyond it)")


if __name__ == "__main__":
    main()
