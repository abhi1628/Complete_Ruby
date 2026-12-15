"""Lesson 04.03 - Immutable strings (Python twin of 03_immutable_strings.rb).

Python str is ALWAYS immutable: there is nothing to freeze and no bang methods.
"""


def main() -> None:
    # --- 1. Strings cannot change ---
    str1 = "Hello World"
    print(str1)

    # --- 2. Trying to change one raises TypeError ---
    try:
        str1[0] = "J"  # type: ignore[index]
    except TypeError as e:
        print(f"TypeError: {e}")

    # --- 3. Every operation returns a new string ---
    str2 = str1 + " Hello Ruby"
    print(str2)

    # --- 4. Need a mutable text buffer? Use a list of parts or io.StringIO ---
    parts = list(str1)
    parts.append("!")
    print("".join(parts))

    # --- 5. Methods never mutate in place ---
    word = "ruby"
    print(f"word.upper() => {word.upper()}, word is still {word}")
    word = word.upper()  # rebinding the name is the only way
    print(f"after rebinding word is {word}")


if __name__ == "__main__":
    main()
