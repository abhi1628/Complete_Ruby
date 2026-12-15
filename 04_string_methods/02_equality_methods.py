"""Lesson 04.02 - ==, is and casefold (Python twin of 02_equality_methods.rb)."""


def main() -> None:
    a = "".join(["Hel", "lo"])  # built at runtime, so it is a distinct object
    b = "hello"
    c = "".join(["He", "llo"])

    # --- 1. == only (no eql?); 1 == 1.0 is True and hash(1) == hash(1.0) ---
    print(f"a == b => {a == b}")
    print(f"a == c => {a == c}")
    print(f"1 == 1.0 => {1 == 1.0}, type check: {type(1) is type(1.0)}")

    # --- 2. 'is' is Ruby's equal? ---
    print(f"a is c => {a is c} (same text, different objects)")
    print(f"a is a => {a is a}")

    # --- 3. casefold() for case-insensitive comparison ---
    print(f"a.casefold() == b.casefold() => {a.casefold() == b.casefold()}")
    print(f"'straße'.casefold() == 'STRASSE'.casefold() => {'straße'.casefold() == 'STRASSE'.casefold()}")


if __name__ == "__main__":
    main()
