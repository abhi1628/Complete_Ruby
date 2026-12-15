# frozen_string_literal: true

# Lesson 05.01 - Adding two numbers
# Original: add_2_nums.rb
# Python twin: 01_add_two_numbers.py
# Run: ruby 05_operators/01_add_two_numbers.rb 12 30
#
# Cleanup: the original computed the sum twice and wrapped an Integer in
# Integer() again. It also crashed with an unexplained ArgumentError on bad input.

def add(a, b) = a + b

def main(args = ARGV)
  raw1 = args.fetch(0, '12')
  raw2 = args.fetch(1, '30')

  # --- 1. Strict parsing: Integer() rejects "12abc" ---
  num1 = Integer(raw1, exception: false)
  num2 = Integer(raw2, exception: false)
  if num1.nil? || num2.nil?
    warn "Please pass two whole numbers, got #{raw1.inspect} and #{raw2.inspect}"
    return
  end
  puts "The result is: #{add(num1, num2)}"

  # --- 2. Lenient parsing: to_i turns junk into 0 (the original's second method) ---
  puts "With to_i: #{raw1.to_i + raw2.to_i}"

  # --- 3. Floats work with the same method (duck typing) ---
  puts "add(1.5, 2.25) = #{add(1.5, 2.25)}"
  puts "add('Ruby', 'ist') = #{add('Ruby', 'ist')}  (+ is just a method call: 'Ruby'.+('ist'))"
end

main if __FILE__ == $PROGRAM_NAME
