"""Lesson 03.06 - Multi-line strings and formatted output (Python twin)."""

ROWS = (("Apple", 3, 0.5), ("Banana", 12, 0.25), ("Cherry", 100, 0.1))


def receipt(rows) -> str:
    lines = [f"{name:<8} {qty:4d} x {price:5.2f} = {qty * price:7.2f}" for name, qty, price in rows]
    total = sum(qty * price for _, qty, price in rows)
    lines.append(f"{'TOTAL':>27} {total:7.2f}")
    return "\n".join(lines)


def main() -> None:
    # --- 1. Format spec mini-language ---
    print(f"{3.14159:05.1f}|{'ab':<6}|{5:+d}|{255:x}|{12345.678:e}")

    # --- 2. Old %-formatting still exists ---
    print("%s scored %d%%" % ("Abhi", 95))

    # --- 3. Padding helpers ---
    print("left".ljust(10, ".") + "right".rjust(10, "."))
    print("centre".center(20, "*"))

    # --- 4. Multi-line f-string ---
    print(f"""Receipt
-------
{receipt(ROWS)}
""")

    # --- 5. Thousands separators are built into the format spec ---
    print(f"{1_234_567:,}")


if __name__ == "__main__":
    main()
