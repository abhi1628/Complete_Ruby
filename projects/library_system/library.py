"""Library system - Python twin of lib/library.rb and library.rb.

Run: python projects/library_system/library.py
"""

from __future__ import annotations

import re
from collections import Counter
from collections.abc import Callable, Iterator
from dataclasses import dataclass
from datetime import date, timedelta
from functools import total_ordering


class LibraryError(Exception):
    pass


class NotAvailableError(LibraryError):
    pass


class LimitReachedError(LibraryError):
    pass


class UnknownRecordError(LibraryError):
    pass


@total_ordering
@dataclass(eq=False)
class Book:
    isbn: str
    title: str
    author: str
    year: int
    copies: int = 1

    def __lt__(self, other: Book) -> bool:
        return (self.author, self.title) < (other.author, other.title)

    def __eq__(self, other: object) -> bool:
        return isinstance(other, Book) and (self.author, self.title) == (other.author, other.title)

    def __hash__(self) -> int:
        return hash(self.isbn)

    def __str__(self) -> str:
        return f"{self.title} by {self.author} ({self.year})"


MEMBER_LIMITS = {"student": 3, "standard": 5, "premium": 10}


@dataclass(frozen=True)
class Member:
    id: int
    name: str
    tier: str = "standard"

    @property
    def limit(self) -> int:
        return MEMBER_LIMITS[self.tier]


@dataclass
class Loan:
    book: Book
    member: Member
    borrowed_on: date
    due_on: date
    returned_on: date | None = None

    @property
    def is_open(self) -> bool:
        return self.returned_on is None

    def days_late(self, today: date | None = None) -> int:
        end = self.returned_on or today or date.today()
        return max((end - self.due_on).days, 0)


def default_fine_policy(days_late: int) -> int:
    return min(days_late * 5, 200)


class Library:
    LOAN_DAYS = 14

    def __init__(self, fine_policy: Callable[[int], int] = default_fine_policy) -> None:
        self._books: dict[str, Book] = {}
        self._members: dict[int, Member] = {}
        self.loans: list[Loan] = []
        self._fine_policy = fine_policy

    def __iter__(self) -> Iterator[Book]:
        return iter(self._books.values())

    def __len__(self) -> int:
        return len(self._books)

    def add_book(self, **attrs) -> Book:
        book = Book(**attrs)
        self._books[book.isbn] = book
        return book

    def add_member(self, id: int, name: str, tier: str = "standard") -> Member:  # noqa: A002
        member = Member(id, name, tier)
        self._members[id] = member
        return member

    def available_copies(self, isbn: str) -> int:
        return self._book(isbn).copies - sum(1 for loan in self._open_loans() if loan.book.isbn == isbn)

    def borrow(self, isbn: str, member_id: int, on: date | None = None) -> Loan:
        on = on or date.today()
        book, member = self._book(isbn), self._member(member_id)
        if self.available_copies(isbn) <= 0:
            raise NotAvailableError(f"no copies of '{book.title}' left")
        if len([x for x in self._open_loans() if x.member == member]) >= member.limit:
            raise LimitReachedError(f"{member.name} already has {member.limit} books")
        loan = Loan(book, member, on, on + timedelta(days=self.LOAN_DAYS))
        self.loans.append(loan)
        return loan

    def return_book(self, isbn: str, member_id: int, on: date | None = None) -> int:
        for loan in self._open_loans():
            if loan.book.isbn == isbn and loan.member.id == member_id:
                loan.returned_on = on or date.today()
                return self._fine_policy(loan.days_late())
        raise UnknownRecordError(f"member {member_id} has not borrowed {isbn}")

    def search(self, text: str) -> list[Book]:
        pattern = re.compile(re.escape(text), re.IGNORECASE)
        return sorted(b for b in self if pattern.search(b.title) or pattern.search(b.author))

    def overdue(self, today: date | None = None) -> list[Loan]:
        return [loan for loan in self._open_loans() if loan.days_late(today) > 0]

    def report(self, today: date | None = None) -> dict:
        late = self.overdue(today)
        decades = Counter(f"{b.year // 10 * 10}s" for b in self)
        loan_counts = Counter(x.book.title for x in self.loans)
        return {
            "books": len(self),
            "copies": sum(b.copies for b in self),
            "on_loan": len(self._open_loans()),
            "overdue": [f"{x.member.name}: {x.book.title} ({x.days_late(today)} days)" for x in late],
            "fines_due": sum(self._fine_policy(x.days_late(today)) for x in late),
            "popular": [t for t, _ in sorted(loan_counts.items(), key=lambda kv: (-kv[1], kv[0]))[:3]],
            "by_decade": dict(sorted(decades.items())),
        }

    def _book(self, isbn: str) -> Book:
        try:
            return self._books[isbn]
        except KeyError:
            raise UnknownRecordError(f"unknown ISBN {isbn}") from None

    def _member(self, member_id: int) -> Member:
        try:
            return self._members[member_id]
        except KeyError:
            raise UnknownRecordError(f"unknown member {member_id}") from None

    def _open_loans(self) -> list[Loan]:
        return [loan for loan in self.loans if loan.is_open]


def seed(library: Library) -> None:
    for isbn, title, author, year, copies in [
        ("978-1-93778-549-9", "Eloquent Ruby", "Russ Olsen", 2011, 2),
        ("978-1-68050-254-0", "Programming Ruby 3.3", "Noel Rappin", 2024, 1),
        ("978-1-49205-635-5", "Fluent Python", "Luciano Ramalho", 2022, 2),
        ("978-0-13-235088-4", "Clean Code", "Robert C. Martin", 2008, 1),
        ("978-0-20-161622-4", "The Pragmatic Programmer", "Andrew Hunt", 1999, 1),
    ]:
        library.add_book(isbn=isbn, title=title, author=author, year=year, copies=copies)
    library.add_member(1, "Asha", "student")
    library.add_member(2, "Ravi")


def main() -> None:
    lib = Library()
    seed(lib)
    start = date(2026, 11, 1)
    print("Catalogue (sorted with total_ordering):")
    for b in sorted(lib):
        print(f"  {b}")
    print(f"\nSearch 'ruby': {[b.title for b in lib.search('ruby')]}")
    lib.borrow("978-1-93778-549-9", 1, on=start)
    lib.borrow("978-1-49205-635-5", 1, on=start)
    lib.borrow("978-1-93778-549-9", 2, on=start + timedelta(days=3))
    lib.borrow("978-0-13-235088-4", 2, on=start + timedelta(days=5))
    try:
        lib.borrow("978-1-93778-549-9", 2, on=start + timedelta(days=6))
    except NotAvailableError as e:
        print(f"Refused: {e}")
    fine = lib.return_book("978-1-49205-635-5", 1, on=start + timedelta(days=20))
    print(f"Asha returned Fluent Python 6 days late, fine Rs {fine}")
    report_day = start + timedelta(days=30)
    print(f"\nReport on {report_day}:")
    for k, v in lib.report(report_day).items():
        print(f"  {k:<9} {v}")


if __name__ == "__main__":
    main()
