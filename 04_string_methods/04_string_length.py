"""Lesson 04.04 - String length (Python twin of 04_string_length.rb)."""

import re


def length_without_spaces(text: str) -> int:
    return len(text.replace(" ", ""))


def main() -> None:
    text = "Hello World"
    # --- 1. len() is a function, not a method ---
    print(f"Length of the string with spaces is: {len(text)}")
    # --- 2. replace() instead of delete() ---
    print(f"Length of the string without spaces is: {length_without_spaces(text)}")
    # --- 3. Regex ---
    messy = "a b\tc\n"
    squeezed = re.sub(r"\s", "", messy)
    print(f"Without any whitespace: {len(squeezed)}")
    # --- 4. Characters vs bytes (no built-in grapheme count in Python) ---
    word = "नमस्ते"
    print(f"{word}: {len(word)} chars, {len(word.encode())} bytes")


if __name__ == "__main__":
    main()
