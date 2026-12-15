"""Lesson 15.03 - Retrying and breaking out of nested loops (Python twin).

Python has no 'retry' keyword or catch/throw; use a loop and a function return instead.
"""

from collections.abc import Callable


class FlakyService:
    def __init__(self, failures: int) -> None:
        self.failures = failures

    def __call__(self) -> str:
        if self.failures > 0:
            self.failures -= 1
            raise OSError("temporary network glitch")
        return "OK"


def with_retries(max_attempts: int, fn: Callable[[], str]) -> str:
    for attempt in range(1, max_attempts + 1):
        try:
            return fn()
        except OSError as e:
            print(f"  attempt {attempt} failed: {e}")
            if attempt == max_attempts:
                raise
    raise AssertionError("unreachable")


def find_pair(numbers: list[int], target: int) -> tuple[int, int] | None:
    for i, a in enumerate(numbers):
        for b in numbers[i + 1 :]:
            if a + b == target:
                return (a, b)  # return is Python's "throw :found"
    return None


def main() -> None:
    print(f"result: {with_retries(3, FlakyService(2))}")
    try:
        with_retries(2, FlakyService(5))
    except OSError as e:
        print(f"gave up: {e}")
    print(f"find_pair => {find_pair([3, 9, 4, 7], 11)}")


if __name__ == "__main__":
    main()
