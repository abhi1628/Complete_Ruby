"""Lesson 18.01 - getattr, hasattr and introspection (Python twin)."""

import inspect
import math


class Calculator:
    def add(self, a: int, b: int) -> int:
        return a + b

    def sub(self, a: int, b: int) -> int:
        return a - b

    def mul(self, a: int, b: int) -> int:
        return a * b

    def div(self, a: int, b: int) -> float:
        return math.nan if b == 0 else a / b


def run_command(calc: Calculator, line: str):
    op, *args = line.split()
    method = getattr(calc, op, None)  # getattr is Ruby's send / public_send
    if method is None or op.startswith("_"):
        return f"unknown command {op}"
    return method(*map(int, args))


def main() -> None:
    calc = Calculator()
    for cmd in ["add 2 3", "mul 4 5", "div 7 2", "pow 2 8"]:
        print(f"{cmd:<8} => {run_command(calc, cmd)}")
    methods = sorted(name for name, _ in inspect.getmembers(Calculator, inspect.isfunction))
    print(f"methods: {methods}")
    print(f"signature(add): {inspect.signature(Calculator.add)}")
    print(f"hasattr(5, '__add__') = {hasattr(5, '__add__')}")
    setattr(calc, "memory", 42)
    print(f"getattr(calc, 'memory') = {getattr(calc, 'memory')}")


if __name__ == "__main__":
    main()
