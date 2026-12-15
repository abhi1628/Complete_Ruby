# frozen_string_literal: true

# Lesson 08.02 - Sum of digits
# Original: sum_of_digits.rb
# Python twin: 02_sum_of_digits.py
# Run: ruby 08_number_programs/02_sum_of_digits.rb 9875
#
# Bug fixed: with a negative number the original looped FOREVER. Ruby's
# integer division rounds toward negative infinity, so -1 / 10 is -1 and
# `n != 0` never becomes false. We sum the digits of the absolute value.

def sum_of_digits(n)
  n = n.abs
  sod = 0
  while n != 0
    sod += n % 10
    n /= 10
  end
  sod
end

# Keep summing until one digit is left (the "digital root").
def digital_root(n)
  n = sum_of_digits(n) while n.abs > 9
  n.abs
end

def main(args = ARGV)
  n = Integer(args.fetch(0, '9875'))
  puts "The sum is: #{sum_of_digits(n)}"
  puts "Integer#digits: #{n.abs.digits.inspect} -> #{n.abs.digits.sum}"
  puts "Digital root: #{digital_root(n)}"
  puts "Why the original hung: -1 / 10 = #{-1 / 10}, -1 % 10 = #{-1 % 10}"
end

main if __FILE__ == $PROGRAM_NAME
