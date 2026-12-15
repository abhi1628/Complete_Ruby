"""Lesson 19.04 - Python equivalents of the Ruby 4.0 additions (twin of 04_ruby4_features.rb)."""


def main() -> None:
    # --- 1. set has always been built in ---
    tags = {"ruby", "python", "ruby"}
    print(f"set is built in: {len(tags)} unique tags")
    # --- 2. No rfind for lists; search reversed() ---
    readings = [3, 8, 5, 12, 7]
    print(f"last even reading: {next((r for r in reversed(readings) if r % 2 == 0), None)}")
    # --- 3. Line continuation needs parentheses ---
    ok = all(r > 0 for r in readings) and len(readings) > 3 and 0 not in readings
    print(f"multi-line condition: {ok}")
    # --- 4. Parallelism: multiprocessing, concurrent.futures, or free-threaded builds (3.13+) ---
    print("Parallel work: concurrent.futures.ProcessPoolExecutor or free-threaded Python")
    # --- 5. Python 3.13+ ships an experimental JIT too (build-time flag) ---
    print("JIT: CPython 3.13+ has an experimental copy-and-patch JIT")


if __name__ == "__main__":
    main()
