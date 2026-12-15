"""Lesson 13.04 - dataclasses and NamedTuple (Python twin of 04_struct_and_data.rb)."""

import math
from dataclasses import dataclass, replace


@dataclass  # Ruby's Struct: mutable, __eq__ and __repr__ for free
class Point:
    x: float
    y: float

    def distance_to(self, other: "Point") -> float:
        return math.hypot(self.x - other.x, self.y - other.y)


@dataclass(frozen=True)  # Ruby's Data: immutable value object
class Coord:
    lat: float
    lng: float

    def __str__(self) -> str:
        return f"({self.lat:.4f}, {self.lng:.4f})"


def main() -> None:
    p1, p2 = Point(0, 0), Point(x=3, y=4)
    print(f"p2={p2!r} distance={p1.distance_to(p2)}")
    p1.x = 10
    print(f"dataclass is mutable: {p1!r}, == {Point(10, 0) == p1}")
    pune = Coord(lat=18.5204, lng=73.8567)
    print(f"frozen dataclass: {pune}")
    try:
        pune.lat = 0  # type: ignore[misc]
    except AttributeError:
        print("frozen dataclass instances can't be changed")
    moved = replace(pune, lat=19.0)
    print(f"replace() returns a copy: {moved}, original {pune}")
    match pune:
        case Coord(lat=float(lat)) if lat > 0:
            print(f"northern hemisphere (lat {lat})")


if __name__ == "__main__":
    main()
