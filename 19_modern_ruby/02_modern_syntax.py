"""Lesson 19.02 - Modern Python syntax compared with modern Ruby (Python twin)."""


def area(width: int, height: int) -> int:
    return width * height


def forward_target(*args, block=None, **opts) -> str:
    return f"args={list(args)} opts={opts} block={block() if block else 'none'}"


def logged(*args, **kwargs) -> str:  # forwarding is *args, **kwargs in Python
    return forward_target(*args, **kwargs)


def main() -> None:
    x, y = 1, 2
    point = dict(x=x, y=y)  # no shorthand; dict(x=x) is the closest
    print(f"dict: {point}")
    print(f"area: {area(3, 4)}")
    print(f"forwarding: {logged(1, 2, mode='fast', block=lambda: 'blk')}")
    print(f"comprehension: {[n * 10 for n in [1, 2, 3]]}")
    grade = lambda s: "F" if s <= 59 else "B" if s <= 79 else "A"  # noqa: E731
    print(f"grades: {[grade(s) for s in (45, 70, 99)]}")
    d = {"a": 1, "b": 2, "c": 3}
    print(f"except: { {k: v for k, v in d.items() if k != 'b'} }  intersect: {bool({1, 2} & {2, 9})}")
    print(f"set: {sorted({3, 1, 3})}")
    # Walrus operator (3.8) has no direct Ruby twin because Ruby assignment is already an expression
    if (n := len("ruby")) > 3:
        print(f"walrus: n={n}")


if __name__ == "__main__":
    main()
