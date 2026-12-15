"""Lesson 04.08 - Everyday string methods (Python twin of 08_common_methods.rb)."""

import re


def slugify(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def palindrome(text: str) -> bool:
    clean = re.sub(r"[^a-z0-9]", "", text.lower())
    return clean == clean[::-1]


def main() -> None:
    s = "  Ruby is Fun  "
    # --- 1. Case ---
    print([s.upper(), s.lower(), s.swapcase(), "ruby".capitalize()])
    # --- 2. Whitespace ---
    print([s.strip(), s.lstrip(), s.rstrip()])
    # --- 3. Split and join (note: Python keeps the empty field too) ---
    print("a,b,,c".split(","))
    print("one two  three".split())
    # --- 4. Replace: count=1 is Ruby's sub; str.translate is Ruby's tr ---
    print("cat hat bat".replace("at", "og", 1) + " | " + "cat hat bat".replace("at", "og"))
    print("hello".translate(str.maketrans("el", "ip")))
    print(re.sub(r"(\d+)-(\d+)-(\d+)", r"\3/\2/\1", "2026-12-15"))
    # --- 5. Questions ---
    print(f"'b' in 'abc'={'b' in 'abc'}  not ''={not ''}  re.match={bool(re.match(r'^[A-Z]', 'Abc'))}")
    # --- 6. Helpers ---
    print(slugify("Hello, Ruby World!"))
    print(f"palindrome('A man, a plan, a canal: Panama') => {palindrome('A man, a plan, a canal: Panama')}")
    # --- 7. Iterate ---
    print(list("abc"), [ord(c) for c in "abc"], "l1\nl2".splitlines(keepends=True), sep="\n")


if __name__ == "__main__":
    main()
