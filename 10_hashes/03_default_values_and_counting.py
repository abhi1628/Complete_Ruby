"""Lesson 10.03 - defaultdict and Counter (Python twin)."""

from collections import Counter, defaultdict

TEXT = "the quick brown fox jumps over the lazy dog the end"


def word_counts(text: str) -> dict[str, int]:
    counts: defaultdict[str, int] = defaultdict(int)
    for w in text.split():
        counts[w] += 1
    return dict(counts)


def top_words(text: str, n: int) -> list[tuple[str, int]]:
    return Counter(text.split()).most_common(n)


def main() -> None:
    print(word_counts(TEXT))
    print(f"top 2: {top_words(TEXT, 2)}")
    groups: defaultdict[int, list[str]] = defaultdict(list)
    for w in TEXT.split():
        groups[len(w)].append(w)
    print(dict(sorted(groups.items())))
    # dict.setdefault is the other way to get a default per key
    shared: dict[str, list[int]] = {}
    shared.setdefault("a", []).append(1)
    print(f"setdefault: {shared}")
    print(sorted(Counter("mississippi").items(), key=lambda kv: (-kv[1], kv[0])))


if __name__ == "__main__":
    main()
