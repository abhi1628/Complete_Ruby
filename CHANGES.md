# Changes in v2 (Ruby_Scripts → Complete_Ruby)

Version 2 turns the 30 flat scripts into a structured course. Every original
program is kept (renamed, cleaned up and placed in a topic folder) and each one
now has a Python twin next to it.

## Where every original file went

| Original | New location |
|---|---|
| `displaying_output.rb` | `01_getting_started/01_displaying_output.rb` |
| `escape_chars.rb` | `01_getting_started/02_escape_chars.rb` |
| `user_defined_inputs.rb` | `01_getting_started/03_user_input.rb` |
| `find_datatype.rb` | `02_variables_and_types/01_find_datatype.rb` |
| `creating_strings.rb` | `03_strings/01_creating_strings.rb` |
| `quotes_difference.rb` | `03_strings/02_quotes_difference.rb` |
| `print_quoted_string.rb` | `03_strings/03_print_quoted_string.rb` |
| `concate_strings.rb` | `03_strings/04_concatenation.rb` |
| `interpolation.rb` | `03_strings/05_interpolation.rb` |
| `compare_str_1.rb` | `04_string_methods/01_compare_strings.rb` |
| `compare_str_2.rb` | `04_string_methods/02_equality_methods.rb` |
| `immutable_str.rb` | `04_string_methods/03_immutable_strings.rb` |
| `string_length.rb` | `04_string_methods/04_string_length.rb` |
| `string_index.rb` | `04_string_methods/05_string_index.rb` |
| `substring.rb` | `04_string_methods/06_substring.rb` |
| `count_vowels.rb` | `04_string_methods/07_count_vowels.rb` |
| `add_2_nums.rb` | `05_operators/01_add_two_numbers.rb` |
| `area_of_rectangle.rb` | `05_operators/02_area_of_rectangle.rb` |
| `find_greater.rb` | `06_conditionals/01_find_greater.rb` |
| `check_leap_year.rb` | `06_conditionals/02_check_leap_year.rb` |
| `add_even_nums.rb` | `07_loops/01_add_even_numbers.rb` |
| `add_odd_nums.rb` | `07_loops/02_add_odd_numbers.rb` |
| `factorial_using_for.rb` | `07_loops/03_factorial_for.rb` |
| `factorial_using_while.rb` | `07_loops/04_factorial_while.rb` |
| `print_table.rb` | `07_loops/05_multiplication_table.rb` |
| `count_digits.rb` | `08_number_programs/01_count_digits.rb` |
| `sum_of_digits.rb` | `08_number_programs/02_sum_of_digits.rb` |
| `fibonacci.rb` | `08_number_programs/03_fibonacci.rb` |
| `prime_with_flag.rb` | `08_number_programs/04_prime_with_flag.rb` |
| `prime_without_flag.rb` | `08_number_programs/05_prime_without_flag.rb` |

## Bugs fixed

| File | Bug | Fix |
|---|---|---|
| `sum_of_digits.rb` | Looped **forever** on negative numbers (`-1 / 10` is `-1` in Ruby, so `n != 0` never became false) | Sum the digits of `n.abs` |
| `prime_without_flag.rb` | Reported 0, 1 and negative numbers as prime (empty range fell through to `true`) | Return `false` below 2 |
| `fibonacci.rb` | Dropped the first term: printed 1, 1, 2, 3 ... for 0, 1 | Record `a` before advancing |
| `count_digits.rb` | Said 0 and every negative number had 0 digits | Use `abs`; 0 has one digit |
| `concate_strings.rb` | Mutated string literals with `<<` / `concat`; Ruby 3.4+ warns and it raises `FrozenError` once literals are frozen | Mutate a copy (`+''`, `dup`) |
| `find_datatype.rb` | Used `respond_to?(:to_i)` as an "is Integer" test, but strings and `nil` respond to `to_i` too | Teach `is_a?` for types and `respond_to?` for capabilities |
| `quotes_difference.rb` | `'#{Mystr1}'` had the wrong name, and `'''...'''` was labelled a double-quoted string | Explain that Ruby has no triple quotes (adjacent literals) |
| `check_leap_year.rb` | Printed nothing when the first year was larger than the second | Swap the bounds |

## Other clean-ups

- `add_odd_nums.rb`: removed `i += 1` inside `for` (it had no effect) and an unused variable.
- `add_2_nums.rb`: removed the duplicate sum and the redundant `Integer(Integer(...))`; bad input now gets a message instead of a crash.
- `prime_with_flag.rb`: checks divisors only up to the square root and prints each factor pair once.
- `immutable_str.rb`: rescues the `FrozenError` it demonstrates, so the lesson runs to the end.
- `count_vowels.rb`: the method returns the count instead of printing it, so it can be tested.
- `area_of_rectangle.rb`: accepts decimals and rejects negative sides.
- `compare_str_*.rb`: `Str1`-style names were constants; now ordinary variables.
- `string_length.rb`: "sting" typo.
- `displaying_output.rb`: added the missing final newline.
- Every program reads command-line arguments with sensible defaults instead of blocking on `gets`, so they can all run in tests. `01_getting_started/03_user_input.rb` still shows `gets`.
- Every file starts with `# frozen_string_literal: true`.

## Added

- 51 new lessons (topics 09 to 20 plus new lessons in 01 to 08), 81 lessons in total, each with a Python twin.
- A README per topic with a Ruby vs Python table, pitfalls and exercises.
- `Ruby_vs_Python_cheatsheet.md`.
- Four projects, each in Ruby and Python with tests: `todo_cli`, `library_system`, `text_analyzer`, `html_dsl`.
- Test suite: every lesson and project runs on Ruby and Python, 60 parity cases check that Ruby and Python twins give the same answers, and the text analyzer and HTML builder outputs are compared across languages.
- RuboCop and ruff configuration, `Rakefile`, `Gemfile`, `pyproject.toml`, GitHub Actions CI on Ruby 3.3 / 3.4 / 4.0 and Python 3.11 to 3.14.
