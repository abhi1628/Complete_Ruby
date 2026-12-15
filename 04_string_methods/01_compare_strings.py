"""Lesson 04.01 - Comparing strings with == (Python twin of 01_compare_strings.rb)."""


def same_text(a: str, b: str) -> bool:
    return a == b


def main() -> None:
    str1, str2, str3 = "Hello", "hello", "Hello"

    # --- 1. == compares content ---
    print(f"str1 and str2 are {'equal' if same_text(str1, str2) else 'not equal'}")
    print(f"str1 and str3 are {'equal' if same_text(str1, str3) else 'not equal'}")

    # --- 2. != ---
    print(f"str1 != str2 => {str1 != str2}")

    # --- 3. No <=> in Python; use < and > (sort uses __lt__) ---
    print(f"'apple' < 'banana' => {'apple' < 'banana'}")
    print(f"'Zebra' < 'apple' => {'Zebra' < 'apple'} (uppercase sorts first)")
    print(sorted(["pear", "Apple", "banana"]))
    print(sorted(["pear", "Apple", "banana"], key=str.lower))


if __name__ == "__main__":
    main()
