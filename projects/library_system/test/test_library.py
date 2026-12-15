"""pytest twin of library_test.rb."""

from datetime import date, timedelta

import pytest
from library import Library, LimitReachedError, NotAvailableError, UnknownRecordError

DAY = date(2026, 1, 1)


def days(n: int) -> date:
    return DAY + timedelta(days=n)


@pytest.fixture
def lib():
    lib = Library()
    lib.add_book(isbn="A", title="Alpha", author="Zed", year=1999, copies=1)
    lib.add_book(isbn="B", title="Beta", author="Amy", year=2005, copies=2)
    lib.add_member(1, "Stu", "student")
    lib.add_member(2, "Pat", "premium")
    return lib


def test_books_sort_by_author_then_title(lib):
    assert [b.title for b in sorted(lib)] == ["Beta", "Alpha"]


def test_borrow_reduces_available_copies(lib):
    lib.borrow("B", 1, on=DAY)
    assert lib.available_copies("B") == 1


def test_cannot_borrow_when_no_copies(lib):
    lib.borrow("A", 1, on=DAY)
    with pytest.raises(NotAvailableError):
        lib.borrow("A", 2, on=DAY)


def test_member_limit():
    lib = Library()
    for i in range(4):
        lib.add_book(isbn=str(i), title=f"T{i}", author="X", year=2000)
    lib.add_member(9, "Kid", "student")
    for i in range(3):
        lib.borrow(str(i), 9, on=DAY)
    with pytest.raises(LimitReachedError):
        lib.borrow("3", 9, on=DAY)


@pytest.mark.parametrize(("returned_after", "fine"), [(14, 0), (20, 30), (200, 200)])
def test_fines_follow_policy_and_cap(lib, returned_after, fine):
    lib.borrow("A", 1, on=DAY)
    assert lib.return_book("A", 1, on=days(returned_after)) == fine


def test_custom_fine_policy():
    lib = Library(fine_policy=lambda d: d * 2)
    lib.add_book(isbn="X", title="X", author="X", year=2000)
    lib.add_member(1, "A")
    lib.borrow("X", 1, on=DAY)
    assert lib.return_book("X", 1, on=days(24)) == 20


def test_unknown_records(lib):
    with pytest.raises(UnknownRecordError):
        lib.borrow("nope", 1)
    with pytest.raises(UnknownRecordError):
        lib.borrow("A", 99)
    with pytest.raises(UnknownRecordError):
        lib.return_book("A", 1)


def test_search_is_case_insensitive(lib):
    assert [b.title for b in lib.search("AMY")] == ["Beta"]


def test_report(lib):
    lib.borrow("A", 1, on=DAY)
    report = lib.report(days(20))
    assert report["on_loan"] == 1
    assert report["fines_due"] == 30
    assert report["by_decade"] == {"1990s": 1, "2000s": 1}
