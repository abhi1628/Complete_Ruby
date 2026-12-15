"""Lesson 06.04 - case/when -> match/case (Python twin of 04_case_when.rb).

Python's match (3.10+) matches STRUCTURE, not ===, so ranges need guards.
"""

import re


def grade(score: int) -> str:
    match score:
        case s if 90 <= s <= 100:
            return "A"
        case s if 80 <= s < 90:
            return "B"
        case s if 70 <= s < 80:
            return "C"
        case s if 0 <= s < 70:
            return "F"
        case _:
            return "invalid"


def classify(value: object) -> str:
    match value:
        case int() | float():
            return "number"
        case str() if re.fullmatch(r"\d+", value):
            return "numeric string"
        case str():
            return "string"
        case None:
            return "nothing"
        case _ if hasattr(value, "__iter__"):
            return "collection"
        case _:
            return "something else"


def main() -> None:
    for s in (95, 85, 72, 40, 120):
        print(f"{s} -> {grade(s)}")
    for v in (42, "42", "ruby", None, [1, 2], object()):
        print(f"{v!r} -> {classify(v)}")
    temp = 31
    feeling = "hot" if temp > 30 else "pleasant" if temp > 15 else "cold"
    print(f"{temp}C feels {feeling}")


if __name__ == "__main__":
    main()
