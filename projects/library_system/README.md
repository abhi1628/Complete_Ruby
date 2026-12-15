# Library system

A small domain model for a lending library: books, members with borrowing limits, loans with due dates, late fines and a report.

**Ruby ideas on show:** classes with `Comparable`, `include Enumerable`, `Data.define` and `Struct`, an exception hierarchy, keyword arguments, a fine policy injected as a lambda, `group_by` / `tally` / `sort_by` reports.
**Python twin:** `@dataclass`, `@total_ordering`, `__iter__`, `Counter`, a callable fine policy.

```bash
ruby projects/library_system/library.rb
python projects/library_system/library.py
```

Rules: loans last 14 days, members can hold 3 (student), 5 (standard) or 10 (premium) books, and the default fine is Rs 5 a day capped at Rs 200 per loan. Pass `fine_policy: ->(days) { ... }` to change it.

| File | What it does |
|---|---|
| `lib/library.rb` | `Book`, `Member`, `Loan`, `Library` and the error classes |
| `library.rb` | Demo: seeds a catalogue, borrows, refuses, returns with a fine, prints a report |
| `library.py` | The model and the demo in one Python file |
| `test/library_test.rb` / `test/test_library.py` | 9 Minitest tests / 11 pytest tests |

## Ideas to extend it

1. Add reservations: a queue per book that is served when a copy comes back.
2. Save and load the library as JSON.
3. Add a `renew` method that extends a loan once, unless someone has reserved the book.
