"""Lesson 14.01 - Namespaces (Python twin of 01_modules_as_namespaces.rb).

In Python every .py FILE is a module; a class or SimpleNamespace can group things inside one file.
"""

import math
import os
from types import SimpleNamespace


class Geometry:
    PI_APPROX = 3.14159

    @staticmethod
    def circle_area(r: float) -> float:
        return Geometry.PI_APPROX * r * r

    @staticmethod
    def deg_to_rad(deg: float) -> float:
        return math.radians(deg)

    class Vector:
        def __init__(self, x: float, y: float) -> None:
            self.x, self.y = x, y

        def length(self) -> float:
            return math.hypot(self.x, self.y)


Units = SimpleNamespace(Length=SimpleNamespace(km_to_miles=lambda km: km * 0.621371))


def main() -> None:
    print(f"Geometry.circle_area(2) = {Geometry.circle_area(2)}")
    print(f"Geometry.PI_APPROX = {Geometry.PI_APPROX}")
    print(f"Geometry.Vector(3, 4).length() = {Geometry.Vector(3, 4).length()}")
    print(f"Units.Length.km_to_miles(10) = {round(Units.Length.km_to_miles(10), 2)}")
    print(f"deg_to_rad(180) = {Geometry.deg_to_rad(180)}")
    print(f"os.sep={os.sep} math.sqrt(2)={round(math.sqrt(2), 4)}")


if __name__ == "__main__":
    main()
