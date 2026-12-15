"""Python twin of lib/todo_list.rb: frozen dataclasses, JSON persistence, the iterator protocol."""

from __future__ import annotations

import json
import re
from collections.abc import Iterator
from dataclasses import asdict, dataclass, field, replace
from datetime import date, timedelta
from pathlib import Path

PRIORITIES = ("low", "normal", "high")


class TodoError(Exception):
    pass


@dataclass(frozen=True)
class Task:  # Ruby: Data.define
    id: int
    title: str
    priority: str = "normal"
    due: date | None = None
    done: bool = False
    tags: tuple[str, ...] = field(default_factory=tuple)

    def overdue(self, today: date | None = None) -> bool:
        return not self.done and self.due is not None and self.due < (today or date.today())

    def to_json_dict(self) -> dict:
        d = asdict(self)
        d["due"] = self.due.isoformat() if self.due else None
        d["tags"] = list(self.tags)
        return d

    @classmethod
    def from_json_dict(cls, d: dict) -> Task:
        due = date.fromisoformat(d["due"]) if d.get("due") else None
        return cls(d["id"], d["title"], d["priority"], due, d["done"], tuple(d.get("tags") or ()))

    def __str__(self) -> str:
        box = "[x]" if self.done else "[ ]"
        extras = [x for x in (f"due {self.due}" if self.due else None, " ".join(f"#{t}" for t in self.tags)) if x]
        extra = f"  ({', '.join(extras)})" if extras else ""
        return f"{self.id:3d} {box} {self.priority:<6} {self.title}{extra}"


class TodoList:
    def __init__(self, path: str | Path) -> None:
        self.path = Path(path)
        self._tasks: list[Task] = (
            [Task.from_json_dict(d) for d in json.loads(self.path.read_text())] if self.path.exists() else []
        )

    def __iter__(self) -> Iterator[Task]:  # Ruby: include Enumerable + def each
        return iter(self._tasks)

    def __len__(self) -> int:
        return len(self._tasks)

    def add(
        self,
        title: str,
        priority: str = "normal",
        due: str | date | None = None,
        tags: list[str] | tuple[str, ...] = (),
    ) -> Task:
        if not title.strip():
            raise TodoError("title cannot be empty")
        if priority not in PRIORITIES:
            raise TodoError(f"priority must be one of {', '.join(PRIORITIES)}")
        task = Task(
            self._next_id(), title.strip(), priority, self._parse_due(due), False, tuple(t.lower() for t in tags)
        )
        self._tasks.append(task)
        self._save()
        return task

    def complete(self, task_id: int) -> Task:
        task = self._find(task_id)
        updated = replace(task, done=True)  # Ruby: task.with(done: true)
        self._tasks[self._tasks.index(task)] = updated
        self._save()
        return updated

    def remove(self, task_id: int) -> Task:
        task = self._find(task_id)
        self._tasks.remove(task)
        self._save()
        return task

    def pending(self) -> list[Task]:
        return [t for t in self if not t.done]

    def overdue(self, today: date | None = None) -> list[Task]:
        return [t for t in self if t.overdue(today)]

    def tagged(self, tag: str) -> list[Task]:
        return [t for t in self if tag.lower() in t.tags]

    def agenda(self) -> list[Task]:
        return sorted(self.pending(), key=lambda t: (-PRIORITIES.index(t.priority), t.due or date.max, t.id))

    def stats(self, today: date | None = None) -> dict:
        return {
            "total": len(self),
            "done": sum(t.done for t in self),
            "pending": len(self.pending()),
            "overdue": len(self.overdue(today)),
            "by_priority": {p: sum(t.priority == p for t in self) for p in PRIORITIES},
        }

    def _next_id(self) -> int:
        return max((t.id for t in self), default=0) + 1

    def _find(self, task_id: int) -> Task:
        for t in self:
            if t.id == task_id:
                return t
        raise TodoError(f"no task with id {task_id}")

    @staticmethod
    def _parse_due(value: str | date | None) -> date | None:
        if value is None or isinstance(value, date):
            return value
        if value == "today":
            return date.today()
        if value == "tomorrow":
            return date.today() + timedelta(days=1)
        if m := re.fullmatch(r"\+(\d+)d", value):
            return date.today() + timedelta(days=int(m.group(1)))
        try:
            return date.fromisoformat(value)
        except ValueError:
            raise TodoError(f"cannot understand due date {value!r} (use YYYY-MM-DD, today, tomorrow or +3d)") from None

    def _save(self) -> None:
        self.path.write_text(json.dumps([t.to_json_dict() for t in self._tasks], indent=2))
