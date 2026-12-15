"""Lesson 20.02 - Fakes and mocks (Python twin of 02_spec_style_and_fakes.rb).

Python ships unittest.mock in the standard library.
Run: python 20_testing/02_spec_style_and_fakes.py
"""

import unittest
from dataclasses import dataclass
from unittest.mock import Mock, call


class ReminderService:
    def __init__(self, clock, mailer) -> None:
        self.clock = clock
        self.mailer = mailer

    def send_due(self, tasks: list[dict]) -> int:
        due = [t for t in tasks if t["due"] <= self.clock.today]
        for t in due:
            self.mailer.deliver(to=t["owner"], subject=f"Due: {t['title']}")
        return len(due)


@dataclass
class FixedClock:
    today: int


class ReminderServiceTest(unittest.TestCase):
    def setUp(self) -> None:  # Minitest's before
        self.mailer = Mock()
        self.service = ReminderService(FixedClock(20), self.mailer)
        self.tasks = [
            {"title": "Pay rent", "owner": "asha", "due": 15},
            {"title": "Renew domain", "owner": "ravi", "due": 20},
            {"title": "Plan trip", "owner": "asha", "due": 28},
        ]

    def test_returns_count(self) -> None:
        self.assertEqual(2, self.service.send_due(self.tasks))

    def test_emails_only_due_owners(self) -> None:
        self.service.send_due(self.tasks)
        self.mailer.deliver.assert_has_calls(
            [call(to="asha", subject="Due: Pay rent"), call(to="ravi", subject="Due: Renew domain")]
        )

    def test_nothing_due(self) -> None:
        self.assertEqual(0, self.service.send_due([self.tasks[-1]]))
        self.mailer.deliver.assert_not_called()


if __name__ == "__main__":
    unittest.main()
