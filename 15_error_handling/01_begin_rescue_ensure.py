"""Lesson 15.01 - try / except / else / finally (Python twin)."""


def parse_age(text: object) -> int | str:
    try:
        age = int(text)  # type: ignore[call-overload]
        if age < 0:
            raise ValueError("age can't be negative")
        return age
    except (ValueError, TypeError) as e:
        return f"invalid ({type(e).__name__}: {e})"


def divide(a: int, b: int) -> int | None:
    result = None
    try:
        result = a // b
    except ZeroDivisionError as e:
        print(f"  except: {e}")
    else:
        print("  else: no error happened")
    finally:
        print("  finally: always runs (close files, release locks...)")
    return result


def main() -> None:
    for t in ["42", "-1", "abc", None]:
        print(f"parse_age({t!r}) => {parse_age(t)}")
    print(f"divide(10, 2) => {divide(10, 2)}")
    print(f"divide(1, 0) => {divide(1, 0)}")
    # No inline rescue; contextlib.suppress or a helper function instead
    print(f"ZeroDivisionError.__mro__: {[c.__name__ for c in ZeroDivisionError.__mro__][:-1]}")


if __name__ == "__main__":
    main()
