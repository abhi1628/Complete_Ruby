"""Lesson 03.04 - Concatenating strings (Python twin of 04_concatenation.rb).

Python strings are always immutable, so every "append" builds a new string.
"""


def main() -> None:
    # --- 1. + creates a new string ---
    print("Hello " + "World")

    # --- 2. Adjacent literals are joined at compile time (same as Ruby) ---
    print("Hello World")

    # --- 3. += rebinds the name to a NEW string (no in-place append) ---
    str3 = "Hello "
    str3 += "World"
    print(str3)

    # --- 4. For many pieces, collect in a list and join (Ruby's << on a buffer) ---
    parts = ["Hello ", "Wor", "ld"]
    print("".join(parts))

    # --- 5. f-strings are the idiomatic way ---
    name = "World"
    print(f"Hello {name}")

    # --- 6. Joining many pieces ---
    print(" ".join(["Hello", "World", "from", "Ruby"]))

    # --- 7. No aliasing surprise: += makes a new object ---
    original = "abc"
    alias_ref = original
    alias_ref += "def"
    print(f"original is still {original!r}")


if __name__ == "__main__":
    main()
