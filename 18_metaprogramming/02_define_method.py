"""Lesson 18.02 - Generating methods with setattr and descriptors (Python twin)."""

from collections.abc import Callable


class Order:
    STATUSES = ("pending", "paid", "shipped", "cancelled")

    def __init__(self) -> None:
        self.status = "pending"


def _make_methods(s: str):
    def is_status(self) -> bool:
        return self.status == s

    def set_status(self):
        self.status = s
        return self

    return is_status, set_status


for _s in Order.STATUSES:  # Ruby's define_method in a loop
    _is, _set = _make_methods(_s)
    setattr(Order, f"is_{_s}", _is)
    setattr(Order, f"mark_{_s}", _set)


class Validated:
    """A descriptor: Python's way to build attr_accessor-like 'macros' with validation."""

    def __init__(self, check: Callable[[object], bool]) -> None:
        self.check = check

    def __set_name__(self, owner, name: str) -> None:
        self.name = name

    def __get__(self, obj, objtype=None):
        return obj.__dict__.get(self.name) if obj else self

    def __set__(self, obj, value) -> None:
        if not self.check(value):
            raise ValueError(f"invalid {self.name}: {value!r}")
        obj.__dict__[self.name] = value


class User:
    age = Validated(lambda v: isinstance(v, int) and 0 <= v <= 150)
    email = Validated(lambda v: "@" in str(v))


def main() -> None:
    order = Order()
    print(f"is_pending: {order.is_pending()}")  # type: ignore[attr-defined]
    order.mark_paid()  # type: ignore[attr-defined]
    print(f"after mark_paid: is_paid {order.is_paid()}, is_shipped {order.is_shipped()}")  # type: ignore[attr-defined]
    user = User()
    user.age = 30
    user.email = "a@b.c"
    print(f"user.age={user.age} user.email={user.email}")
    try:
        user.age = -5
    except ValueError as e:
        print(e)


if __name__ == "__main__":
    main()
