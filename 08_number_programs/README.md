# 08 · Number programs

Classic exercises: digits, digit sums, Fibonacci, primes, sieve, GCD/LCM, Armstrong and perfect numbers.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_count_digits.rb](01_count_digits.rb) | [01_count_digits.py](01_count_digits.py) | Counting the digits of a number | `count_digits.rb` |
| [02_sum_of_digits.rb](02_sum_of_digits.rb) | [02_sum_of_digits.py](02_sum_of_digits.py) | Sum of digits | `sum_of_digits.rb` |
| [03_fibonacci.rb](03_fibonacci.rb) | [03_fibonacci.py](03_fibonacci.py) | Fibonacci series | `fibonacci.rb` |
| [04_prime_with_flag.rb](04_prime_with_flag.rb) | [04_prime_with_flag.py](04_prime_with_flag.py) | Prime check with a flag, showing the factors | `prime_with_flag.rb` |
| [05_prime_without_flag.rb](05_prime_without_flag.rb) | [05_prime_without_flag.py](05_prime_without_flag.py) | Prime check with an early return | `prime_without_flag.rb` |
| [06_sieve_gcd_and_more.rb](06_sieve_gcd_and_more.rb) | [06_sieve_gcd_and_more.py](06_sieve_gcd_and_more.py) | Sieve of Eratosthenes, GCD/LCM, Armstrong and perfect numbers | new |

Run a lesson and its twin side by side:

```bash
ruby 08_number_programs/01_count_digits.rb
python 08_number_programs/01_count_digits.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Digits | `123.digits # => [3, 2, 1]` | `[int(d) for d in str(123)]` |
| Integer square root | `Integer.sqrt(n)` | `math.isqrt(n)` |
| GCD / LCM | `a.gcd(b)`, `a.lcm(b)` | `math.gcd`, `math.lcm` |
| Memoise | `Hash.new { \|h, n\| h[n] = ... }` | `@functools.cache` |
| Binary | `42.to_s(2)` | `f"{42:b}"` |
| Big integers | automatic | automatic |

## Watch out

- Integer division floors toward negative infinity in both languages: `-1 / 10` is `-1`. That made the original `sum_of_digits.rb` loop forever on negative input.
- Numbers below 2 are not prime. The original `prime_without_flag.rb` said 0 and 1 were prime because its range was empty.
- Only test divisors up to the square root: `prime_with_flag.rb` used to test every number up to n - 1 and printed every factor pair twice.

## Exercises

1. Write `reverse_number(n)` without converting to a string, and `palindrome_number?(n)`.
2. Print all twin primes below 200 using `sieve`.
3. Find the first Fibonacci number with 100 digits. Compare the Ruby and Python run times.
