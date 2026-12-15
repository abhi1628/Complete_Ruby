# frozen_string_literal: true

# Lesson 07.04 - Factorial with while, until and recursion
# Original: factorial_using_while.rb
# Python twin: 04_factorial_while.py
# Run: ruby 07_loops/04_factorial_while.rb 10

def factorial_while(num)
  raise ArgumentError, 'factorial is not defined for negative numbers' if num.negative?

  fact = 1
  i = 1
  while i <= num
    fact *= i
    i += 1
  end
  fact
end

def factorial_until(num)
  fact = 1
  until num <= 1
    fact *= num
    num -= 1
  end
  fact
end

def factorial_recursive(num) = num <= 1 ? 1 : num * factorial_recursive(num - 1)

def main(args = ARGV)
  num = Integer(args.fetch(0, '10'))
  puts "The factorial of #{num} is: #{factorial_while(num)}"
  puts "until: #{factorial_until(num)}, recursive: #{factorial_recursive(num)}"
rescue ArgumentError => e
  warn "Error: #{e.message}"
end

main if __FILE__ == $PROGRAM_NAME
