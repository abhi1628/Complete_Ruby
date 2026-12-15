"""Lesson 17.01 - map, filter, reduce and comprehensions (Python twin)."""

from collections import Counter, defaultdict
from functools import reduce

ORDERS = [
    {"id": 1, "customer": "asha", "total": 250.0, "status": "paid"},
    {"id": 2, "customer": "ravi", "total": 90.5, "status": "pending"},
    {"id": 3, "customer": "asha", "total": 120.0, "status": "paid"},
    {"id": 4, "customer": "meera", "total": 610.0, "status": "refunded"},
    {"id": 5, "customer": "ravi", "total": 45.0, "status": "paid"},
]


def revenue_by_customer(orders: list[dict]) -> dict[str, float]:
    out: defaultdict[str, float] = defaultdict(float)
    for o in orders:
        if o["status"] == "paid":
            out[o["customer"]] += o["total"]
    return dict(out)


def main() -> None:
    print(f"totals: {[o['total'] for o in ORDERS]}")
    print(f"paid ids: {[o['id'] for o in ORDERS if o['status'] == 'paid']}")
    print(f"sum with reduce: {reduce(lambda acc, o: acc + o['total'], ORDERS, 0)}")
    print(f"sum with sum:    {sum(o['total'] for o in ORDERS)}")
    print(f"revenue by customer: {revenue_by_customer(ORDERS)}")
    print(f"biggest order: {max(ORDERS, key=lambda o: o['total'])['id']}")
    print(f"statuses: {dict(Counter(o['status'] for o in ORDERS))}")
    print(
        f"any refunded? {any(o['status'] == 'refunded' for o in ORDERS)}  "
        f"all > 10? {all(o['total'] > 10 for o in ORDERS)}"
    )
    print(f"find first pending: {next(o for o in ORDERS if o['status'] == 'pending')['id']}")
    big = list(dict.fromkeys(o["customer"] for o in ORDERS if o["total"] > 100))
    print(f"big customer names: {big}")
    lo, hi = min(ORDERS, key=lambda o: o["total"]), max(ORDERS, key=lambda o: o["total"])
    print(f"min/max ids: {[lo['id'], hi['id']]}")


if __name__ == "__main__":
    main()
