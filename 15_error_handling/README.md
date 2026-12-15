# 15 · Error handling

`begin`/`rescue`/`else`/`ensure`, custom exception classes, `retry`, `raise` with a cause, and `catch`/`throw`.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_begin_rescue_ensure.rb](01_begin_rescue_ensure.rb) | [01_begin_rescue_ensure.py](01_begin_rescue_ensure.py) | begin / rescue / else / ensure | new |
| [02_custom_exceptions.rb](02_custom_exceptions.rb) | [02_custom_exceptions.py](02_custom_exceptions.py) | Custom exception classes | new |
| [03_retry_raise_and_catch.rb](03_retry_raise_and_catch.rb) | [03_retry_raise_and_catch.py](03_retry_raise_and_catch.py) | retry, raise, and catch/throw | new |

Run a lesson and its twin side by side:

```bash
ruby 15_error_handling/01_begin_rescue_ensure.rb
python 15_error_handling/01_begin_rescue_ensure.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Try | `begin ... rescue E => e` | `try: ... except E as e:` |
| No error | `else` | `else` |
| Always | `ensure` | `finally` |
| Raise | `raise ArgumentError, 'msg'` | `raise ValueError('msg')` |
| Re-raise | `raise` | `raise` |
| Retry | `retry` | loop |
| Custom error | `class MyError < StandardError` | `class MyError(Exception)` |
| Cause | automatic (`e.cause`) | `raise X from err` |
| Exit nested loops | `catch`/`throw` | `return` from a function |

## Watch out

- Inherit custom errors from `StandardError`, not `Exception`: a bare `rescue` only catches `StandardError`.
- A method body is an implicit `begin` block, so `rescue` can go straight inside `def`.
- `catch`/`throw` is control flow, not error handling.

## Exercises

1. Write `safe_read(path)` that returns the file contents or a friendly message for missing and unreadable files.
2. Add a `ValidationError` with an `errors` hash to a sign-up form validator.
3. Write `with_retries(attempts:, wait:)` that backs off 0.1s, 0.2s, 0.4s.
