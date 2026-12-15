"""Lesson 11.02 - Default, keyword, *args, **kwargs and callables (Python twin)."""

from collections.abc import Callable


def greet(name: str, greeting: str = "Hello") -> str:
    return f"{greeting}, {name}!"


def price_tag(amount: float, *, currency: str, decimals: int = 2) -> str:
    # everything after * is keyword-only, just like Ruby keyword args
    return f"{currency} {amount:.{decimals}f}"


def average(*numbers: float) -> float:
    return sum(numbers) / len(numbers) if numbers else 0


def build_tag(name: str, **attrs: str) -> str:
    attr_text = "".join(f' {k}="{v}"' for k, v in attrs.items())
    return f"<{name}{attr_text}>"


def repeat(times: int, fn: Callable[[int], str]) -> list[str]:
    # Python has no blocks: pass a function (often a lambda) instead
    return [fn(i) for i in range(times)]


def main() -> None:
    print(greet("Ruby"), greet("Python", "Hi"), sep="\n")
    print(price_tag(9.5, currency="INR"), price_tag(3, currency="USD", decimals=0), sep="\n")
    try:
        price_tag(1)  # type: ignore[call-arg]
    except TypeError as e:
        print(f"TypeError: {e}")
    print(f"average(1, 2, 3, 4)={average(1, 2, 3, 4)} average()={average()}")
    print(f"unpack a list into args: {average(*[10, 20])}")
    print(build_tag("a", href="/home", **{"class": "nav"}))  # 'class' is a keyword in Python
    opts = {"id": "main"}
    print(build_tag("div", **opts))
    print(repeat(3, lambda i: f"item {i}"))


if __name__ == "__main__":
    main()
