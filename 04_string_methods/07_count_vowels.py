"""Lesson 04.07 - Counting vowels (Python twin of 07_count_vowels.rb)."""

import re
import sys
from collections import Counter


def count_vowels(text: str) -> int:
    return len(re.findall(r"[aeiou]", text, flags=re.IGNORECASE))


def count_vowels_fast(text: str) -> int:
    return sum(text.lower().count(v) for v in "aeiou")


def vowel_frequency(text: str) -> dict[str, int]:
    return dict(sorted(Counter(ch for ch in text.lower() if ch in "aeiou").items()))


def main(args: list[str]) -> None:
    text = args[0] if args else "Programming in Ruby is AWESOME"
    print(f"Text: {text}")
    print(f"Vowels (findall): {count_vowels(text)}")
    print(f"Vowels (count):   {count_vowels_fast(text)}")
    print(f"Frequency: {vowel_frequency(text)}")
    print(f"Consonants: {sum(ch.isascii() and ch.isalpha() for ch in text) - count_vowels(text)}")


if __name__ == "__main__":
    main(sys.argv[1:])
