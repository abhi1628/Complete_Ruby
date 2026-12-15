"""Lesson 09.02 - Transforming lists (Python twin of 02_array_methods.rb)."""

import heapq
from collections import Counter
from itertools import accumulate


def second_largest(numbers: list[int]) -> int | None:
    top = heapq.nlargest(2, set(numbers))
    return top[1] if len(top) > 1 else None


def running_total(numbers: list[int]) -> list[int]:
    return list(accumulate(numbers))


def main() -> None:
    nums = [4, 9, 1, 9, 7, 2]
    # --- 1. sorted() returns a new list; .sort() sorts in place ---
    print(f"sorted={sorted(nums)} desc={sorted(nums, reverse=True)} max={max(nums)} min(2)={heapq.nsmallest(2, nums)}")
    # --- 2. Unique (order kept), compact, flatten ---
    flat = [x for sub in [[1], [2, 3]] for x in sub]
    print(f"uniq={list(dict.fromkeys(nums))} compact={[x for x in [1, None, 2] if x is not None]} flatten={flat}")
    # --- 3. Comprehensions replace map/select/reject ---
    print(f"map={[n * 10 for n in nums]} select={[n for n in nums if n % 2]} reject={[n for n in nums if not n % 2]}")
    evens = [n for n in nums if n % 2 == 0]
    odds = [n for n in nums if n % 2]
    print(f"partition => evens {evens}, odds {odds}")
    # --- 4. Aggregates ---
    print(f"sum={sum(nums)} count(9)={nums.count(9)} Counter={dict(Counter(nums))}")
    # --- 5. In-place methods return None (a classic beginner trap) ---
    copy = nums.copy()
    copy.sort()
    print(f"after .sort(): {copy}, original untouched: {nums}")
    # --- 6. Small algorithms ---
    print(f"second_largest={second_largest(nums)} running_total={running_total([1, 2, 3, 4])}")
    print(f"rotate={[1, 2, 3][1:] + [1, 2, 3][:1]} zip={list(zip([1, 2], ['a', 'b']))}")


if __name__ == "__main__":
    main()
