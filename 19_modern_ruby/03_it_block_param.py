"""Lesson 19.03 - Python has no implicit block parameter (twin of 03_it_block_param.rb).

Comprehensions name the loop variable explicitly, so there is no need for 'it'.
"""


def main() -> None:
    print([n * n for n in [1, 2, 3]])
    print([w for w in ["apple", "kiwi", "banana"] if len(w) > 4])
    print({w: len(w) for w in ["ruby", "python"]})
    print({"name": "Ruby", "key": 1})
    print("Python strings have always been immutable, so there is nothing to 'chill'.")
    try:
        None.upper()  # type: ignore[attr-defined]
    except AttributeError as e:
        print(e)


if __name__ == "__main__":
    main()
