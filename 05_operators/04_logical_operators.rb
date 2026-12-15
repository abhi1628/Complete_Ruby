# frozen_string_literal: true

# Lesson 05.04 - Logical operators: && || ! vs and or not
# Python twin: 04_logical_operators.py

def main
  # --- 1. && || ! return one of their operands (not always true/false) ---
  puts "nil || 'default' => #{(nil || 'default').inspect}"
  puts "'a' && 'b' => #{('a' && 'b').inspect}"
  puts "!nil => #{!nil}, !!'text' => #{!!'text'}" # rubocop:disable Style/DoubleNegation

  # --- 2. Short-circuiting ---
  calls = []
  false && calls << :never
  true || calls << :never
  puts "calls made: #{calls.inspect}"

  # --- 3. `and` / `or` have VERY low precedence (lower than =) ---
  result = true and false
  puts "result = true and false   -> result is #{result}  (assignment happened first!)"
  result = true && false
  puts "result = true && false    -> result is #{result}"

  # --- 4. Their real use: control flow ---
  value = nil
  value or puts('`or` as control flow: value was nil')

  # --- 5. Ternary and safe navigation ---
  age = 20
  puts age >= 18 ? 'adult' : 'minor'
  puts "nil&.length => #{nil&.length.inspect}"
end

main if __FILE__ == $PROGRAM_NAME
