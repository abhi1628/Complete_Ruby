# frozen_string_literal: true

# Lesson 08.05 - Prime check with an early return
# Original: prime_without_flag.rb
# Python twin: 05_prime_without_flag.py
# Run: ruby 08_number_programs/05_prime_without_flag.rb 97
#
# Bug fixed: the original said 0, 1 and every negative number were prime,
# because (2..num/2) is an empty range for them and the method fell through
# to `true`. Numbers below 2 are not prime.

def prime?(num)
  return false if num < 2

  (2..Integer.sqrt(num)).each do |i|
    return false if (num % i).zero?
  end
  true
end

# One-liner using Enumerable#none?
def prime_short?(num) = num > 1 && (2..Integer.sqrt(num)).none? { |i| (num % i).zero? }

def main(args = ARGV)
  n = Integer(args.fetch(0, '97'))
  puts "#{n} is prime: #{prime?(n)}"
  puts "Primes below 50: #{(1...50).select { |i| prime_short?(i) }.join(' ')}"
end

main if __FILE__ == $PROGRAM_NAME
