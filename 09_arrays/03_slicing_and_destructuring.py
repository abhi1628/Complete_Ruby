"""Lesson 09.03 - Slicing, unpacking and star (Python twin)."""


def chunks(seq: list, n: int) -> list[list]:
    """Ruby's each_slice (itertools.batched in Python 3.12+ yields tuples)."""
    return [seq[i : i + n] for i in range(0, len(seq), n)]


def min_max_avg(numbers: list[int]) -> tuple[int, int, float]:
    return min(numbers), max(numbers), sum(numbers) / len(numbers)


def main() -> None:
    letters = list("abcdefg")
    # --- 1. Slices (end-exclusive) ---
    print(f"letters[1:4]={letters[1:4]} letters[-2:]={letters[-2:]}")
    print(f"take(2)={letters[:2]} drop(5)={letters[5:]} chunks(3)={chunks(letters, 3)}")
    print(f"picked={[letters[i] for i in (0, 2, 4)]} every 2nd={letters[::2]}")
    # --- 2. Unpacking ---
    first, second, *rest = letters
    print(f"first={first} second={second} rest={rest}")
    *init, last = letters
    print(f"init={init} last={last}")
    head, (inner_a, inner_b) = [1, [2, 3]]
    print(f"nested: head={head} inner={inner_a},{inner_b}")
    # --- 3. Multiple return values are tuples ---
    low, high, avg = min_max_avg([3, 9, 6])
    print(f"low={low} high={high} avg={avg}")
    # --- 4. * in calls and literals ---
    print(f"max of star: {max(max([4, 1, 8]), *[2, 3])}")
    combined = [0, *letters[:2], *range(1, 4)]
    print(f"combined={combined}")
    # --- 5. Tuple unpacking in for loops ---
    for num, word in [(1, "one"), (2, "two")]:
        print(f"{num} -> {word}")


if __name__ == "__main__":
    main()
