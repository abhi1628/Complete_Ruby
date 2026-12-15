"""Lesson 15.02 - Custom exception classes (Python twin)."""


class ShopError(Exception):
    pass


class OutOfStockError(ShopError):
    def __init__(self, item: str) -> None:
        self.item = item
        super().__init__(f"{item} is out of stock")


class PaymentError(ShopError):
    pass


STOCK = {"pen": 3, "book": 0}


def buy(item: str, wallet: int, price: int) -> str:
    if STOCK.get(item, 0) == 0:
        raise OutOfStockError(item)
    if wallet < price:
        raise PaymentError(f"need {price}, have {wallet}")
    return f"bought {item}"


def main() -> None:
    for item, wallet, price in [("pen", 50, 10), ("book", 50, 10), ("pen", 5, 10)]:
        try:
            print(buy(item, wallet, price))
        except OutOfStockError as e:
            print(f"Sorry: {e} (item={e.item})")
        except ShopError as e:
            print(f"{type(e).__name__}: {e}")
    try:
        try:
            int("x")
        except ValueError as err:
            raise ShopError("bad quantity") from err  # explicit cause
    except ShopError as e:
        print(f"{e}, caused by {type(e.__cause__).__name__}")


if __name__ == "__main__":
    main()
