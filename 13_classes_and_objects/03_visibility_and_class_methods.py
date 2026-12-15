"""Lesson 13.03 - Visibility conventions, classmethods, operator overloading (Python twin).

Python has no enforced private/protected: _name means "internal", __name is name-mangled.
"""

from functools import total_ordering


@total_ordering  # Ruby's Comparable: define == and < and get the rest
class Money:
    def __init__(self, cents: int) -> None:
        self.cents = cents

    @classmethod
    def from_rupees(cls, amount: float) -> "Money":
        return cls(round(amount * 100))

    def __add__(self, other: "Money") -> "Money":
        return Money(self.cents + other.cents)

    def __eq__(self, other: object) -> bool:
        return isinstance(other, Money) and self.cents == other.cents

    def __lt__(self, other: "Money") -> bool:
        return self.cents < other.cents

    def __hash__(self) -> int:
        return hash(self.cents)

    def _whole(self) -> int:  # "private" by convention only
        return self.cents // 100

    def __str__(self) -> str:
        return f"Rs {self._whole()}.{self.cents % 100:02d}"


def main() -> None:
    a = Money.from_rupees(12.5)
    b = Money(799)
    print(f"a={a} b={b} a+b={a + b}")
    print(f"a > b: {a > b}, max: {max(a, b)}")
    print(f"_whole() is still callable: {a._whole()} (convention, not enforcement)")


if __name__ == "__main__":
    main()
