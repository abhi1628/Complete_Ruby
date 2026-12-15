# frozen_string_literal: true

# Lesson 07.01 - Sum of even numbers with a while loop
# Original: add_even_nums.rb
# Python twin: 01_add_even_numbers.py
# Run: ruby 07_loops/01_add_even_numbers.rb 10

# The original algorithm, tidied: i += 1 was repeated in both branches.
def sum_even_while(limit)
  sum = 0
  i = 1
  while i <= limit
    sum += i if i.even?
    i += 1
  end
  sum
end

# Idiomatic: step through the even numbers only.
def sum_even(limit) = 2.step(limit, 2).sum

# Constant time: 2 + 4 + ... + 2k = k(k + 1)
def sum_even_formula(limit)
  k = [limit, 0].max / 2
  k * (k + 1)
end

def main(args = ARGV)
  num = Integer(args.fetch(0, '10'))
  puts "The sum of even numbers up to #{num} is #{sum_even_while(num)}"
  puts "step: #{sum_even(num)}, select: #{(1..num).select(&:even?).sum}, formula: #{sum_even_formula(num)}"
end

main if __FILE__ == $PROGRAM_NAME
