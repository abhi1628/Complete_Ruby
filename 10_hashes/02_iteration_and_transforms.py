"""Lesson 10.02 - Iterating and transforming dicts (Python twin)."""

from collections import defaultdict
from itertools import groupby

SCORES = {"asha": 82, "ravi": 67, "meera": 95, "john": 58}


def passed(scores: dict[str, int], mark: int = 60) -> dict[str, int]:
    return {k: v for k, v in scores.items() if v >= mark}


def invert_grouped(mapping: dict) -> dict:
    out: defaultdict = defaultdict(list)
    for k, v in mapping.items():
        out[v].append(k)
    return dict(out)


def main() -> None:
    for name, score in SCORES.items():
        print(f"{name:<6} {score}")
    print(f"passed: {passed(SCORES)}")
    print(f"failed names: {[n for n, s in SCORES.items() if s < 60]}")
    # --- dict comprehensions replace transform_values / transform_keys ---
    print({k: "pass" if v >= 60 else "fail" for k, v in SCORES.items()})
    print({k.capitalize(): v for k, v in SCORES.items()})
    print(dict(sorted(SCORES.items(), key=lambda kv: -kv[1])))
    print(f"top: {max(SCORES.items(), key=lambda kv: kv[1])}")
    print(dict(zip("abc", [1, 2, 3])))
    words = sorted(["apple", "avocado", "banana"])
    print({k: list(g) for k, g in groupby(words, key=lambda w: w[0])})
    print({k: k.upper() for k in "xy"})
    print(invert_grouped({"a": 1, "b": 2, "c": 1}))


if __name__ == "__main__":
    main()
