"""Lesson 06.02 - Leap years in a range (Python twin of 02_check_leap_year.rb)."""

import calendar
import sys


def leap_year(year: int) -> bool:
    return year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)


def leap_years_between(start: int, stop: int) -> list[int]:
    if start > stop:
        start, stop = stop, start
    return [y for y in range(start, stop + 1) if leap_year(y)]


def main(args: list[str]) -> None:
    a = int(args[0]) if len(args) > 0 else 1896
    b = int(args[1]) if len(args) > 1 else 1905
    for y in range(min(a, b), max(a, b) + 1):
        print(f"{y} is {'a' if leap_year(y) else 'not a'} leap year")
    print(f"Leap years: {', '.join(map(str, leap_years_between(a, b)))}")
    print(f"calendar.isleap(2000) = {calendar.isleap(2000)}, calendar.isleap(1900) = {calendar.isleap(1900)}")


if __name__ == "__main__":
    main(sys.argv[1:])
