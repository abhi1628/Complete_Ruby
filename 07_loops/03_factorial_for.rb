# frozen_string_literal: true

# Lesson 07.03 - Factorial with a for loop
# Original: factorial_using_for.rb
# Python twin: 03_factorial_for.py
# Run: ruby 07_loops/03_factorial_for.rb 20
#
# Fix: negative input silently printed 1. Factorial is undefined there, so we raise.

def factorial_for(n)
  raise ArgumentError, 'factorial is not defined for negative numbers' if n.negative?

  f = 1
  for i in 1..n # rubocop:disable Style/For
    f *= i
  end
  f
end

def main(args = ARGV)
  n = Integer(args.fetch(0, '20'))
  puts "The factorial of #{n} is #{factorial_for(n)}"
  puts "Using reduce: #{(1..n).reduce(1, :*)}"
  puts "30! has #{factorial_for(30).digits.size} digits (Integers never overflow)"
rescue ArgumentError => e
  warn "Error: #{e.message}"
end

main if __FILE__ == $PROGRAM_NAME
