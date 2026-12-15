"""Lesson 19.01 - Structural pattern matching with match/case (Python 3.10+)."""


def describe(event: object) -> str:
    match event:
        case {"type": "click", "x": int(x), "y": int(y)} if x < 0 or y < 0:
            return "click outside the window"
        case {"type": "click", "x": x, "y": y}:
            return f"click at ({x}, {y})"
        case {"type": "key", "key": "q" | "Q"}:
            return "quit"
        case {"type": "key", "key": str(key)}:
            return f"key {key}"
        case {"type": "scroll", "delta": float(d) | int(d)}:
            return f"scroll {'down' if d > 0 else 'up'}"
        case [first, *rest]:
            return f"batch of {len(rest) + 1} events starting with {describe(first)}"
        case None:
            return "no event"
        case _:
            return f"unknown: {event!r}"


def main() -> None:
    events = [
        {"type": "click", "x": 10, "y": 20},
        {"type": "click", "x": -1, "y": 5},
        {"type": "key", "key": "Q"},
        {"type": "key", "key": "a"},
        {"type": "scroll", "delta": -3},
        [{"type": "key", "key": "x"}, {"type": "key", "key": "y"}],
        None,
        {"type": "resize"},
    ]
    for e in events:
        print(describe(e))
    config = {"db": {"user": "admin", "port": 5432}}
    match config:
        case {"db": {"port": port}}:
            print(f"port extracted with match: {port}")
    # Python has no find pattern ([*, x, *]); loop instead
    items = [1, 42, "x", "done", 7]
    pair = next((items[i], items[i + 1]) for i in range(len(items) - 1) if isinstance(items[i], str))
    print(f"found {pair[0]!r} followed by {pair[1]!r}")


if __name__ == "__main__":
    main()
