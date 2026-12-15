"""Lesson 09.01 - List basics (Python twin of 01_array_basics.rb)."""


def main() -> None:
    # --- 1. Creating lists ---
    nums = [5, 3, 8, 1]
    words = "ruby python go".split()
    zeros = [0] * 3
    squares = [i * i for i in range(5)]
    print(nums, words, zeros, squares, sep="\n")
    # --- 2. Reading: out-of-range RAISES IndexError ---
    print(f"first={nums[0]} last={nums[-1]} nums[1]={nums[1]}")
    print(f"safe get: {nums[10] if len(nums) > 10 else 'none'}")
    # --- 3. Adding and removing ---
    nums.append(13)
    nums.insert(0, 0)
    popped = nums.pop()
    shifted = nums.pop(0)
    print(f"after append/insert/pop/pop(0): {nums} (popped {popped}, shifted {shifted})")
    nums.insert(2, 99)
    nums.remove(99)  # removes FIRST match only (Ruby's delete removes all)
    del nums[0]
    print(f"after insert/remove/del: {nums}")
    # --- 4. Questions ---
    print(f"8 in nums={8 in nums} index(8)={nums.index(8)} empty={not nums} len={len(nums)}")
    # --- 5. Combining: no list - list; use comprehensions or sets ---
    print(f"[1, 2] + [3] = {[1, 2] + [3]}, minus = {[x for x in [1, 2, 2, 3] if x != 2]}, [1, 2] * 2 = {[1, 2] * 2}")
    print(f"set & = {sorted({1, 2} & {2, 3})}, set | = {sorted({1, 2} | {2, 3})}")
    # --- 6. Same reference trap: [[]] * 2 shares one inner list ---
    grid = [[] for _ in range(2)]
    grid[0].append("x")
    print(f"grid = {grid}")


if __name__ == "__main__":
    main()
