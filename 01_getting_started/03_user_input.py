"""Lesson 01.03 - Reading user input (Python twin of 03_user_input.rb)."""

import sys


def ask(question: str, default: str) -> str:
    """Ask a question; return the answer, or the default on empty input/EOF."""
    try:
        answer = input(f"{question} ")  # input() already strips the newline
    except EOFError:  # Ruby's gets returns nil instead of raising
        print()
        return default
    return answer or default


def main() -> None:
    # --- 1. input() reads one line without the "\n" ---
    num = ask("Enter a number:", "7")
    print(f"The number entered is: {num}")

    # --- 2. Input is always a str; convert it yourself ---
    value = int(num) if num.lstrip("-").isdigit() else 0
    print(f"{num} + 1 = {value + 1}")

    # --- 3. Text input ---
    text = ask("Enter a string:", "Ruby")
    print(f"The string entered is: {text} ({len(text)} characters)")

    # --- 4. sys.argv[1:] is Ruby's ARGV ---
    print(f"Command-line arguments: {sys.argv[1:]}")


if __name__ == "__main__":
    main()
