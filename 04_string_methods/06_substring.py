"""Lesson 04.06 - Substrings and slices (Python twin of 06_substring.rb)."""

import re


def main() -> None:
    text = "Hello World"

    # --- 1. Slices are ALWAYS end-exclusive, so Ruby's 2..7 is 2:8 ---
    print(f"Original string: {text}")
    print(f"text[2:8] (Ruby 2..7)  => {text[2:8]!r}")

    # --- 2. Ruby's 2...7 is exactly Python's 2:7 ---
    print(f"text[2:7] (Ruby 2...7) => {text[2:7]!r}")

    # --- 3. start, length -> start:start+length ---
    print(f"text[6:11] => {text[6:11]!r}")

    # --- 4. Open-ended slices ---
    print(f"text[6:] => {text[6:]!r}   text[:5] => {text[:5]!r}   text[-5:] => {text[-5:]!r}")

    # --- 5. By pattern ---
    match = re.search(r"W\w+", text)
    print(f"re.search => {match.group() if match else None!r}   'lo' in text => {'lo' in text}")

    # --- 6. Helpers ---
    print(f"startswith('He') => {text.startswith('He')}")
    print(f"removeprefix('Hello ') => {text.removeprefix('Hello ')!r}")
    print(f"reverse => {text[::-1]}   every 2nd char => {text[::2]}")


if __name__ == "__main__":
    main()
