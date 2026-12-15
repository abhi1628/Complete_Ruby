"""Lesson 14.02 - Mixins via multiple inheritance (Python twin)."""

from functools import total_ordering


class Greetable:
    name: str

    def greet(self) -> str:
        return f"Hi, I'm {self.name}"


class Describable:
    name: str

    def describe(self) -> str:
        return f"{type(self).__name__.lower()} {self.name}"


class Countable:
    instances = 0

    @classmethod
    def track(cls) -> None:
        cls.instances += 1


@total_ordering
class Version:
    def __init__(self, text: str) -> None:
        self.parts = [int(p) for p in text.split(".")]

    def __eq__(self, other: object) -> bool:
        return isinstance(other, Version) and self.parts == other.parts

    def __lt__(self, other: "Version") -> bool:
        return self.parts < other.parts

    def __str__(self) -> str:
        return ".".join(map(str, self.parts))


class Person(Greetable, Describable, Countable):
    def __init__(self, name: str) -> None:
        self.name = name
        type(self).track()


def main() -> None:
    ana = Person("Ana")
    Person("Bo")
    print(ana.greet(), ana.describe(), sep="\n")
    print(f"Person.instances = {Person.instances}")
    print(f"Person.__mro__ = {[c.__name__ for c in Person.__mro__][:4]}")
    versions = [Version(v) for v in ["1.10.0", "1.2.9", "1.2.10", "0.9"]]
    print(f"sorted: {', '.join(map(str, sorted(versions)))}")
    print(f"Version('3.4') > Version('3.3.9'): {Version('3.4') > Version('3.3.9')}")
    print(f"max: {max(versions)}")


if __name__ == "__main__":
    main()
