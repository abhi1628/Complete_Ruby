"""Lesson 03.01 - Creating strings (Python twin of 01_creating_strings.rb)."""

import textwrap


def main() -> None:
    # --- 1. Single and double quotes are identical in Python ---
    str1 = "Hello World"
    str2 = "Hello India"
    print(str1, str2, sep="\n")

    # --- 2. Python HAS real triple-quoted strings ---
    triple = """Triple quote string"""
    print(repr(triple))

    # --- 3. Multi-line strings: textwrap.dedent is Ruby's <<~ heredoc ---
    poem = textwrap.dedent("""\
        Ruby is a gem,
        Python is a snake,
        both are fun to learn.
    """)
    print(poem)

    # --- 4. No % literals; pick the other quote or use f-strings ---
    print("Single-quoted: 'no {interpolation}'")
    print(f'Double-quoted: "1 + 1 = {1 + 1}"')
    print("word array literal".split())

    # --- 5. Other constructors ---
    print(str(b"copy", "utf-8"))
    print("ab" * 3)
    print(chr(65) + "BC")


if __name__ == "__main__":
    main()
