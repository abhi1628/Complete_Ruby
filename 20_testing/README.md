# 20 · Testing

Unit tests with Minitest (bundled with Ruby) and their Python twins with `unittest`, including spec style and fakes.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_minitest_basics.rb](01_minitest_basics.rb) | [01_minitest_basics.py](01_minitest_basics.py) | Unit testing with Minitest | new |
| [02_spec_style_and_fakes.rb](02_spec_style_and_fakes.rb) | [02_spec_style_and_fakes.py](02_spec_style_and_fakes.py) | Spec-style tests and hand-written fakes | new |

Run a lesson and its twin side by side:

```bash
ruby 20_testing/01_minitest_basics.rb
python 20_testing/01_minitest_basics.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Test framework | Minitest (also RSpec) | unittest (also pytest) |
| Test class | `< Minitest::Test` | `(unittest.TestCase)` |
| Assert equal | `assert_equal exp, act` | `self.assertEqual(exp, act)` |
| Float compare | `assert_in_delta` | `assertAlmostEqual` |
| Expect error | `assert_raises(E) { }` | `with self.assertRaises(E):` |
| Setup | `def setup` / `before` | `def setUp` |
| Spec style | `describe ... it` | pytest functions |
| Mocks | `minitest-mock` gem (Minitest 6) | `unittest.mock` (stdlib) |

## Watch out

- Minitest 6 (2025) moved `Minitest::Mock` and `stub` into the separate `minitest-mock` gem. Hand-written fakes, as in lesson 02, need nothing extra.
- Run one file with `ruby 20_testing/01_minitest_basics.rb -v`; run the whole repository with `rake test`.
- Inject dependencies (clock, mailer) instead of calling `Date.today` deep inside code, and tests become easy.

## Exercises

1. Write tests first for a `roman(n)` converter, then implement it.
2. Add tests for three lessons from `08_number_programs` (the parity cases in `test/parity_cases.json` show how).
3. Port `02_spec_style_and_fakes.py` to pytest with a fixture.
