"""Lesson 01.01 - Displaying output (Python twin of 01_displaying_output.rb)."""

import sys


def main() -> None:
    # --- 1. print() adds a newline by default (like Ruby's puts) ---
    print("This is my first program in Ruby")
    print("Hello World! This is Ruby.")

    # --- 2. end="" suppresses the newline (like Ruby's print) ---
    print("Hello World! This is Ruby. ", end="")
    print("Ruby is fun like Python")

    # --- 3. Several arguments: Python joins them with a space, Ruby puts uses newlines ---
    print("one", "two", "three", sep="\n")

    # --- 4. Printing a list shows its repr; unpack it to get one item per line ---
    print(*["red", "green", "blue"], sep="\n")

    # --- 5. sys.stdout.write returns the number of characters written ---
    count = sys.stdout.write("written with sys.stdout.write\n")
    print(f"That call wrote {count} characters")


if __name__ == "__main__":
    main()
