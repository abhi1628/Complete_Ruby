"""Lesson 05.02 - Area of a rectangle (Python twin of 02_area_of_rectangle.rb)."""

import math
import sys


def rectangle_area(length: float, breadth: float) -> float:
    if length < 0 or breadth < 0:
        raise ValueError("sides must be non-negative")
    return length * breadth


def rectangle_perimeter(length: float, breadth: float) -> float:
    return 2 * (length + breadth)


def main(args: list[str]) -> None:
    try:
        length = float(args[0]) if len(args) > 0 else 7.5
        breadth = float(args[1]) if len(args) > 1 else 4.0
        print(f"The area of rectangle is {length} x {breadth} = {rectangle_area(length, breadth)}")
        print(f"The perimeter is 2 x ({length} + {breadth}) = {rectangle_perimeter(length, breadth)}")
        print(f"The diagonal is {round(math.hypot(length, breadth), 3)}")
    except ValueError as e:
        print(f"Error: {e}", file=sys.stderr)


if __name__ == "__main__":
    main(sys.argv[1:])
