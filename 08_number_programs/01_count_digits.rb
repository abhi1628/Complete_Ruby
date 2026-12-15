# frozen_string_literal: true

# Lesson 08.01 - Counting the digits of a number
# Original: count_digits.rb
# Python twin: 01_count_digits.py
# Run: ruby 08_number_programs/01_count_digits.rb -90210
#
# Bugs fixed: the original loop `while num > 0` reported 0 digits for 0 and
# for every negative number. We work on the absolute value and treat 0 as one digit.

def count_digits(num)
  num = num.abs
  return 1 if num.zero?

  count = 0
  while num.positive?
    count += 1
    num /= 10
  end
  count
end

def main(args = ARGV)
  num = Integer(args.fetch(0, '-90210'))
  puts "The count is: #{count_digits(num)}"
  # Shorter alternatives:
  puts "digits.size: #{num.abs.digits.size}, to_s.length: #{num.abs.to_s.length}"
end

main if __FILE__ == $PROGRAM_NAME
