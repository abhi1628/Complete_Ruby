# frozen_string_literal: true

# Lesson 08.04 - Prime check with a flag, showing the factors
# Original: prime_with_flag.rb
# Python twin: 04_prime_with_flag.py
# Run: ruby 08_number_programs/04_prime_with_flag.rb 36
#
# Improvements: the original printed every factor pair twice (2 x 18 and
# 18 x 2) and tested every number up to num - 1. Testing up to the square
# root finds each pair once and is much faster.

# Return the factor pairs [i, num / i] with i <= sqrt(num).
def factor_pairs(num)
  return [] if num < 2

  (2..Integer.sqrt(num)).filter_map { |i| [i, num / i] if (num % i).zero? }
end

def prime_with_flag?(num)
  return false if num < 2

  is_prime = true
  (2..Integer.sqrt(num)).each do |i|
    if (num % i).zero?
      is_prime = false
      break
    end
  end
  is_prime
end

def main(args = ARGV)
  num = Integer(args.fetch(0, '36'))
  if num < 2
    puts 'Number should be greater than 1.'
    return
  end
  factor_pairs(num).each { |i, j| puts "#{i} x #{j} = #{num}" }
  puts prime_with_flag?(num) ? "#{num} is prime." : "Hence #{num} is not prime."
end

main if __FILE__ == $PROGRAM_NAME
