"""Lesson 02.05 - Variables, constants and symbols (Python twin)."""

from enum import Enum
from typing import Final

MAX_SPEED: Final = 120  # a constant by convention; type checkers enforce Final


class Status(Enum):  # Enum is the closest thing to a group of Ruby symbols
    ACTIVE = "active"
    BANNED = "banned"


def main() -> None:
    # --- 1. Variables ---
    user_name = "Abhi"
    age = 25
    print(f"{user_name} is {age}")

    # --- 2. Tuple unpacking and swapping ---
    a, b = 1, 2
    a, b = b, a
    print(f"after swap a={a}, b={b}")

    # --- 3. Constants and immutability: use a tuple instead of freeze ---
    print(f"MAX_SPEED = {MAX_SPEED}")
    colours = ("red", "green")
    print(f"tuple is immutable: {type(colours).__name__}")

    # --- 4. No symbols; short strings are often interned, Enum gives named constants ---
    print(f"Status.ACTIVE is Status.ACTIVE => {Status.ACTIVE is Status.ACTIVE}")
    print(f"Status('banned') => {Status('banned')}")

    # --- 5. Strings are the usual dict keys ---
    person = {"name": "Matz", "lang": "ruby"}
    print(f"person['name'] => {person['name']}")

    # --- 6. Scope is decided by where you assign, plus global/nonlocal keywords ---
    print("global, self.attr, ClassName.attr, CONSTANT, local")


if __name__ == "__main__":
    main()
