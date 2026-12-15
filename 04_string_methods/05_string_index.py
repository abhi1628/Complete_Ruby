"""Lesson 04.05 - Walking through a string by index (Python twin)."""

import sys


def indexed_chars(text: str) -> list[tuple[int, str]]:
    return list(enumerate(text.replace(" ", "")))


def main(args: list[str]) -> None:
    text = args[0] if args else "Hello Ruby"

    # --- 1. while loop ---
    chars = text.replace(" ", "")
    index = 0
    while index < len(chars):
        print(f"{index} ---> {chars[index]}")
        index += 1

    # --- 2. enumerate() is Ruby's each_with_index ---
    print(" ".join(f"{i}:{ch}" for i, ch in indexed_chars(text)))

    # --- 3. Negative indexes; out of range RAISES IndexError (Ruby returns nil) ---
    try:
        text[100]
    except IndexError:
        print(f"text[0]={text[0]}  text[-1]={text[-1]}  text[100] raises IndexError")

    # --- 4. find() returns -1 when missing, index() raises ---
    print(f"find('l')={text.find('l')}  rfind('l')={text.rfind('l')}")


if __name__ == "__main__":
    main(sys.argv[1:])
