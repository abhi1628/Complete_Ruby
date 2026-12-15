"""Lesson 20.01 - Unit testing with unittest (Python twin of 01_minitest_basics.rb).

Run: python 20_testing/01_minitest_basics.py      (or: python -m pytest 20_testing/01_minitest_basics.py)
"""

import unittest

ABSOLUTE_ZERO_C = -273.15


def c_to_f(celsius: float) -> float:
    if celsius < ABSOLUTE_ZERO_C:
        raise ValueError("below absolute zero")
    return celsius * 9 / 5 + 32


def f_to_c(fahrenheit: float) -> float:
    return (fahrenheit - 32) * 5 / 9


def describe(celsius: float) -> str:
    if celsius < 0:
        return "freezing"
    if celsius < 25:
        return "mild"
    return "hot"


class TemperatureTest(unittest.TestCase):
    def test_boiling_point(self) -> None:
        self.assertEqual(212.0, c_to_f(100))

    def test_round_trip(self) -> None:
        self.assertAlmostEqual(37.0, f_to_c(c_to_f(37)), places=9)

    def test_describe(self) -> None:
        self.assertEqual("freezing", describe(-5))
        self.assertEqual("mild", describe(20))
        self.assertEqual("hot", describe(40))

    def test_rejects_impossible_temperatures(self) -> None:
        with self.assertRaisesRegex(ValueError, "absolute zero"):
            c_to_f(-300)

    def test_membership(self) -> None:
        self.assertNotIn(describe(30), ["freezing", "mild"])


if __name__ == "__main__":
    unittest.main()
