# frozen_string_literal: true

# Lesson 07.02 - Sum of odd numbers with a for loop
# Original: add_odd_nums.rb
# Python twin: 02_add_odd_numbers.py
# Run: ruby 07_loops/02_add_odd_numbers.rb 10
#
# Bug fixed: the original did `i += 1` inside `for i in 1..n`. That has no
# effect (the for loop reassigns i on the next pass), so it only confused the
# reader. Also removed the unused `i = 1` before the loop.

def sum_odd_for(limit)
  total = 0
  for i in 1..limit # rubocop:disable Style/For
    total += i if i.odd?
  end
  total
end

def sum_odd(limit) = (1..limit).step(2).sum

# 1 + 3 + ... + (2k - 1) = k squared
def sum_odd_formula(limit) = ((limit + 1) / 2)**2

def main(args = ARGV)
  n = Integer(args.fetch(0, '10'))
  puts "The sum of odd numbers up to #{n} is #{sum_odd_for(n)}"
  puts "step: #{sum_odd(n)}, formula: #{n.positive? ? sum_odd_formula(n) : 0}"
  # A for loop variable leaks out of the loop (each's block variable does not):
  for leaked in 1..3 do end # rubocop:disable Style/For
  puts "after the for loop, leaked = #{leaked}"
end

main if __FILE__ == $PROGRAM_NAME
