# frozen_string_literal: true

# Lesson 05.03 - Arithmetic, comparison and ranges
# Python twin: 03_arithmetic_and_comparison.py

def main
  a = 17
  b = 5
  # --- 1. Arithmetic ---
  puts "a + b = #{a + b}, a - b = #{a - b}, a * b = #{a * b}"
  puts "a / b = #{a / b}, a % b = #{a % b}, a ** 2 = #{a**2}, a.divmod(b) = #{a.divmod(b)}"
  # --- 2. Compound assignment (there is no ++ or --) ---
  x = 10
  x += 5
  x *= 2
  puts "x = #{x}"
  # --- 3. Comparison and the spaceship operator ---
  puts "a > b: #{a > b}, a == 17: #{a == 17}, a <=> b: #{a <=> b}, b <=> a: #{b <=> a}"
  puts "a.between?(10, 20): #{a.between?(10, 20)}, a.clamp(1, 10): #{a.clamp(1, 10)}"
  # --- 4. Ranges are objects ---
  r = (1..10)
  puts "r.include?(5): #{r.include?(5)}, r.sum: #{r.sum}, (1...10).size: #{(1...10).size}"
  puts "r.step(3).to_a: #{r.step(3).to_a}, ('a'..'e').to_a: #{('a'..'e').to_a}"
  # --- 5. === (case equality) is what case/when uses ---
  puts "(1..10) === 5: #{(1..10) === 5}, Integer === 5: #{Integer === 5}, /ru/ === 'ruby': #{/ru/ === 'ruby'}"
  # --- 6. Operators are methods ---
  puts "5.+(3) = #{5.+(3)}, 5.send(:*, 3) = #{5.send(:*, 3)}"
end

main if __FILE__ == $PROGRAM_NAME
