"""Lesson 07.07 - break, continue, while True (Python twin of 07_loop_control.rb)."""


def first_multiple(numbers: list[int], divisor: int) -> int | None:
    for n in numbers:
        if n % divisor == 0:
            return n
    return None


def main() -> None:
    # --- 1. continue is Ruby's next ---
    odds = []
    for i in range(1, 11):
        if i % 2 == 0:
            continue
        odds.append(i)
    print(f"odds: {odds}")
    # --- 2. break carries no value; for/else or next() helps ---
    found = next((n for n in [3, 8, 11, 20] if n > 10), None)
    print(f"first > 10: {found}")
    # --- 3. while True is Ruby's loop do ---
    n, steps = 27, 0
    while True:
        if n == 1:
            break
        n = n // 2 if n % 2 == 0 else 3 * n + 1
        steps += 1
    print(f"Collatz steps for 27: {steps}")
    # --- 4. while not ---
    countdown = 3
    while countdown != 0:
        print(countdown, end="... ")
        countdown -= 1
    print("liftoff!")
    # --- 5. No do-while: use while True + break ---
    tries = 0
    while True:
        tries += 1
        if not tries < 0:
            break
    print(f"body ran {tries} time(s)")
    print(f"first_multiple([4, 9, 14], 7) = {first_multiple([4, 9, 14], 7)}")


if __name__ == "__main__":
    main()
