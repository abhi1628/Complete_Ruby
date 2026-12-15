"""Lesson 02.04 - None and truthiness (Python twin of 04_nil_and_truthiness.rb).

In Python None, False, 0, 0.0, "", [], {}, set() are ALL falsy.
"""


def truthy(value: object) -> bool:
    return bool(value)


def main() -> None:
    # --- 1. Truth table: note the differences from Ruby for 0, "", [], {} ---
    for v in [None, False, True, 0, "", [], {}, "false"]:
        print(f"{v!r:<8} is {'truthy' if truthy(v) else 'falsy'}")

    # --- 2. Python idiom: rely on falsiness for "empty" ---
    print(f"not '' => {not ''}   not [] => {not []}   0 == 0 => {0 == 0}")

    # --- 3. No &. operator; use a conditional expression ---
    name = None
    print(f"name.upper() if name else None => {name.upper() if name else None}")
    print(f"name or 'anon' => {name or 'anon'}")

    # --- 4. No ||=; write it out (careful: 'or' also replaces 0 and "") ---
    cache = None
    if cache is None:
        cache = "computed once"
    print(f"cache => {cache}")

    # --- 5. Converting None ---
    print(f"str(None) => {str(None)!r}  (Ruby gives '')")


if __name__ == "__main__":
    main()
