# frozen_string_literal: true

# Lesson 08.03 - Fibonacci series
# Original: fibonacci.rb
# Python twin: 03_fibonacci.py
# Run: ruby 08_number_programs/03_fibonacci.rb 0 1 10
#
# Bug fixed: the original printed `a` AFTER advancing, so the first term was
# dropped: starting from 0 and 1 it printed 1, 1, 2, 3 ... instead of 0, 1, 1, 2 ...

def fibonacci(first, second, terms)
  series = []
  a = first
  b = second
  terms.times do
    series << a
    a, b = b, a + b
  end
  series
end

# Memoised recursive version, using a Hash with a default block.
FIB = Hash.new { |memo, n| memo[n] = n < 2 ? n : memo[n - 1] + memo[n - 2] }

def main(args = ARGV)
  a = Integer(args.fetch(0, '0'))
  b = Integer(args.fetch(1, '1'))
  n = Integer(args.fetch(2, '10'))
  puts "The Fibonacci series of the first #{n} terms is:"
  puts fibonacci(a, b, n).join(', ')
  puts "FIB[90] = #{FIB[90]} (memoised)"
end

main if __FILE__ == $PROGRAM_NAME
