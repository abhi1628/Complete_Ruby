"""Lesson 03.02 - Quotes and f-strings (Python twin of 02_quotes_difference.rb).

In Python ' and " are the same. Interpolation comes from the f prefix instead.
"""


def main() -> None:
    lang = "Ruby"

    # --- 1. A plain string never interpolates ---
    print("Single quote string: {lang}")

    # --- 2. An f-string does (Ruby's double quotes) ---
    print(f"Double quote string: {lang}")

    # --- 3. Triple quotes are real multi-line strings; f works with them too ---
    print("""Single quote string (three quotes): {lang}""")
    print(f"""Double quote string (three quotes): {lang}""")

    # --- 4. Escapes work in both; r"" turns them off ---
    print(r"tab:\t(literal)")
    print("tab:\t(real tab)")

    # --- 5. Rule of thumb: ruff/black prefer double quotes everywhere ---
    print("Style is about consistency, not meaning, in Python.")


if __name__ == "__main__":
    main()
