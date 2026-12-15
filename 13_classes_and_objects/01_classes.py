"""Lesson 13.01 - Classes (Python twin of 01_classes.rb)."""

from typing import Self  # Python 3.11+


class BankAccount:
    accounts_opened = 0  # class attribute (Ruby's @@class_var)

    def __init__(self, owner: str, balance: float = 0) -> None:
        self._owner = owner  # leading underscore = "private by convention"
        self._balance = balance
        self.nickname: str | None = None  # plain attribute = attr_accessor
        BankAccount.accounts_opened += 1

    @property  # read-only property = attr_reader
    def owner(self) -> str:
        return self._owner

    @property
    def balance(self) -> float:
        return self._balance

    def deposit(self, amount: float) -> Self:
        if amount <= 0:
            raise ValueError("amount must be positive")
        self._balance += amount
        return self

    def withdraw(self, amount: float) -> Self:
        if amount > self._balance:
            raise ValueError("insufficient funds")
        self._balance -= amount
        return self

    def __str__(self) -> str:
        return f"{self.owner}: {self.balance:.2f}"

    def __repr__(self) -> str:
        return f"BankAccount(owner={self.owner!r}, balance={self.balance})"


def main() -> None:
    acct = BankAccount("Abhi", 100)
    acct.deposit(50).withdraw(30)
    acct.nickname = "savings"
    print(acct, repr(acct), f"nickname={acct.nickname}", sep="\n")
    try:
        acct.withdraw(1_000)
    except ValueError as e:
        print(f"Error: {e}")
    try:
        acct.balance = 5  # type: ignore[misc]
    except AttributeError:
        print("balance has no setter (read-only property)")
    BankAccount("Guido")
    print(f"accounts opened: {BankAccount.accounts_opened}")
    print(f"vars: {list(vars(acct))}")


if __name__ == "__main__":
    main()
