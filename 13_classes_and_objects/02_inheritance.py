"""Lesson 13.02 - Inheritance and super() (Python twin).

Python adds abstract base classes to enforce 'must implement'.
"""

import math
from abc import ABC, abstractmethod


class Shape(ABC):
    def __init__(self, name: str) -> None:
        self.name = name

    @abstractmethod
    def area(self) -> float: ...

    def __str__(self) -> str:
        return f"{self.name} with area {round(self.area(), 2)}"


class Circle(Shape):
    def __init__(self, radius: float) -> None:
        super().__init__("circle")
        self.radius = radius

    def area(self) -> float:
        return math.pi * self.radius**2


class Rectangle(Shape):
    def __init__(self, width: float, height: float, name: str = "rectangle") -> None:
        super().__init__(name)
        self.width, self.height = width, height

    def area(self) -> float:
        return self.width * self.height


class Square(Rectangle):
    def __init__(self, side: float) -> None:
        super().__init__(side, side, "square")

    def __str__(self) -> str:
        return f"{super().__str__()} (a special rectangle)"


def main() -> None:
    shapes = [Circle(1), Rectangle(2, 3), Square(4)]
    for s in shapes:
        print(s)
    print(f"total area: {round(sum(s.area() for s in shapes), 2)}")
    print(f"Square.__mro__: {[c.__name__ for c in Square.__mro__][:4]}")
    print(f"issubclass(Square, Shape): {issubclass(Square, Shape)}")
    try:
        Shape("blob")  # type: ignore[abstract]
    except TypeError as e:
        print(f"TypeError: {e}")


if __name__ == "__main__":
    main()
