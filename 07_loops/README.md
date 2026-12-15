# 07 · Loops

`while`, `until`, `for`, iterators (`times`, `upto`, `step`, `each`), `loop`, `break`, `next` and external enumerators.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_add_even_numbers.rb](01_add_even_numbers.rb) | [01_add_even_numbers.py](01_add_even_numbers.py) | Sum of even numbers with a while loop | `add_even_nums.rb` |
| [02_add_odd_numbers.rb](02_add_odd_numbers.rb) | [02_add_odd_numbers.py](02_add_odd_numbers.py) | Sum of odd numbers with a for loop | `add_odd_nums.rb` |
| [03_factorial_for.rb](03_factorial_for.rb) | [03_factorial_for.py](03_factorial_for.py) | Factorial with a for loop | `factorial_using_for.rb` |
| [04_factorial_while.rb](04_factorial_while.rb) | [04_factorial_while.py](04_factorial_while.py) | Factorial with while, until and recursion | `factorial_using_while.rb` |
| [05_multiplication_table.rb](05_multiplication_table.rb) | [05_multiplication_table.py](05_multiplication_table.py) | Multiplication table | `print_table.rb` |
| [06_iterators.rb](06_iterators.rb) | [06_iterators.py](06_iterators.py) | Iterators: the Ruby way to loop | new |
| [07_loop_control.rb](07_loop_control.rb) | [07_loop_control.py](07_loop_control.py) | break, next, loop and until | new |

Run a lesson and its twin side by side:

```bash
ruby 07_loops/01_add_even_numbers.rb
python 07_loops/01_add_even_numbers.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Repeat n times | `5.times { }` | `for _ in range(5):` |
| Counted loop | `1.upto(10) { }` | `for i in range(1, 11):` |
| Step | `0.step(10, 2) { }` | `range(0, 11, 2)` |
| With index | `each_with_index` | `enumerate()` |
| Skip iteration | `next` | `continue` |
| Exit loop with value | `break value` | `break` (no value) |
| Loop until | `until cond` | `while not cond:` |
| Infinite loop | `loop do ... end` | `while True:` |
| Do-while | `begin ... end while cond` | none |
| Lazy sequence | `Enumerator.new { \|y\| y << v }` | generator with `yield` |

## Watch out

- `for i in 1..n` reassigns `i` every pass, so `i += 1` inside the body does nothing. The original `add_odd_nums.rb` did exactly that.
- A `for` loop variable leaks out of the loop in both Ruby and Python; a Ruby block variable (`each { |i| }`) does not.
- Idiomatic Ruby rarely uses `for` or `while`. Reach for `each`, `times`, `map` and `select` first.

## Exercises

1. Print a right-aligned triangle of `*` of height n using `upto` and `rjust`.
2. Find the first number above 1000 that is divisible by 7 and 13 using `loop` and `break`.
3. Write the Collatz sequence as an `Enumerator` and take until 1. Then write it as a Python generator.
