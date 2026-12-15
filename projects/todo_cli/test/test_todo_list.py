"""pytest twin of todo_list_test.rb."""

import io
from datetime import date, timedelta

import pytest
from todo import run
from todo_list import TodoError, TodoList


@pytest.fixture
def todo(tmp_path):
    return TodoList(tmp_path / "todo.json")


def test_add_assigns_increasing_ids_and_persists(todo):
    todo.add("one")
    todo.add("two", tags=["Home"])
    reloaded = TodoList(todo.path)
    assert [t.id for t in reloaded] == [1, 2]
    assert reloaded.tagged("HOME")[0].tags == ("home",)


@pytest.mark.parametrize(
    "kwargs", [{"title": "   "}, {"title": "x", "priority": "urgent"}, {"title": "x", "due": "someday"}]
)
def test_rejects_bad_input(todo, kwargs):
    with pytest.raises(TodoError):
        todo.add(**kwargs)


def test_complete_returns_new_immutable_task(todo):
    task = todo.add("x")
    done = todo.complete(task.id)
    assert done.done and not task.done
    assert todo.pending() == []


def test_agenda_orders_by_priority_then_due_date(todo):
    todo.add("low", priority="low")
    todo.add("high later", priority="high", due="2030-01-10")
    todo.add("high sooner", priority="high", due="2030-01-02")
    assert [t.title for t in todo.agenda()] == ["high sooner", "high later", "low"]


def test_overdue_and_stats(todo):
    todo.add("late", due="2020-01-01")
    todo.add("fine", due="2099-01-01")
    today = date(2026, 12, 15)
    assert [t.title for t in todo.overdue(today)] == ["late"]
    assert todo.stats(today) == {
        "total": 2,
        "done": 0,
        "pending": 2,
        "overdue": 1,
        "by_priority": {"low": 0, "normal": 2, "high": 0},
    }


def test_relative_due_dates(todo):
    assert todo.add("x", due="+3d").due == date.today() + timedelta(days=3)


def test_cli(tmp_path):
    out = io.StringIO()
    f = str(tmp_path / "t.json")
    assert run(["add", "Ship it", "-p", "high", "--file", f], out) == 0
    assert run(["list", "--file", f], out) == 0
    assert run(["done", "abc", "--file", f], out) == 1
    assert run(["add", "x", "-p", "urgent", "--file", f], out) == 1
    assert "Ship it" in out.getvalue() and "numeric task id" in out.getvalue()
