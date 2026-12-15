"""Lesson 06.03 - 'unless' and modifiers in Python (Python twin).

Python has no unless and no trailing-if statements; use 'if not' and early returns.
"""


def describe_stock(count: int) -> str:
    if count == 0:
        return "out of stock"
    if not count > 0:
        return "invalid count"
    return "running low" if count < 5 else "in stock"


def main() -> None:
    logged_in = False
    # --- 1. if not ---
    if not logged_in:
        print("Please log in")
    # --- 2. One-liners must still put 'if' first ---
    if logged_in:
        print("Welcome back")
    if not logged_in:
        print("Guest mode")
    # --- 3. Guard clauses ---
    for c in (0, -3, 2, 50):
        print(f"{c} -> {describe_stock(c)}")
    # --- 4. Conditional expression ---
    print("dashboard" if logged_in else "login page")


if __name__ == "__main__":
    main()
