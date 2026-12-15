# frozen_string_literal: true

# Lesson 02.02 - Numbers: Integer, Float, Rational, Complex
# Python twin: 02_numbers.py

def main
  # --- 1. Integer division truncates toward negative infinity (like Python's //) ---
  puts "7 / 2   = #{7 / 2}"
  puts "-7 / 2  = #{-7 / 2}"
  puts "7 % 3   = #{7 % 3},  -7 % 3 = #{-7 % 3}"
  puts "7.fdiv(2) = #{7.fdiv(2)}   7 / 2.0 = #{7 / 2.0}"

  # --- 2. Integers are arbitrary precision ---
  puts "2**100 = #{2**100}"
  puts "Underscores for readability: #{1_000_000}"

  # --- 3. Floats are IEEE-754 doubles ---
  puts "0.1 + 0.2 = #{0.1 + 0.2}"
  puts "(0.1 + 0.2).round(2) = #{(0.1 + 0.2).round(2)}"

  # --- 4. Exact fractions with Rational (3r is a Rational literal) ---
  third = 1r / 3
  puts "1/3 + 1/3 + 1/3 = #{third + third + third}"
  puts "0.1r + 0.2r = #{0.1r + 0.2r}"

  # --- 5. Complex numbers (2i is a Complex literal) ---
  z = 3 + 4i
  puts "z = #{z}, |z| = #{z.abs}"

  # --- 6. Handy numeric methods ---
  puts "-5.abs=#{-5.abs}  10.divmod(3)=#{10.divmod(3)}  3.7.floor=#{3.7.floor}  3.2.ceil=#{3.2.ceil}"
  puts "12.even?=#{12.even?}  7.pred=#{7.pred}  255.to_s(2)=#{255.to_s(2)}  'ff'.hex=#{'ff'.hex}"
  puts "Integer.sqrt(50)=#{Integer.sqrt(50)}  Math.sqrt(50)=#{Math.sqrt(50).round(4)}"
end

main if __FILE__ == $PROGRAM_NAME
