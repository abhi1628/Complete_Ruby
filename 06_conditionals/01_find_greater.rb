# frozen_string_literal: true

# Lesson 06.01 - Finding the greater of two numbers
# Original: find_greater.rb
# Python twin: 01_find_greater.py
# Run: ruby 06_conditionals/01_find_greater.rb 8 3

def compare_numbers(n1, n2)
  if n1 > n2
    "#{n1} is greater than #{n2}"
  elsif n1 < n2
    "#{n2} is greater than #{n1}"
  else
    'Both numbers are equal'
  end
end

def main(args = ARGV)
  n1 = Integer(args.fetch(0, '8'))
  n2 = Integer(args.fetch(1, '3'))
  # --- 1. if / elsif / else (note: elsif, not elif) ---
  puts compare_numbers(n1, n2)
  # --- 2. if is an expression: it returns a value ---
  bigger = if n1 >= n2 then n1 else n2 end # rubocop:disable Style/OneLineConditional
  puts "bigger = #{bigger}"
  # --- 3. Built-in helpers ---
  puts "[n1, n2].max = #{[n1, n2].max}, [4, 9, 2].minmax = #{[4, 9, 2].minmax}"
  # --- 4. The spaceship operator gives -1 / 0 / 1 in one step ---
  puts(%w[smaller equal greater][(n1 <=> n2) + 1].then { |word| "n1 is #{word}" })
end

main if __FILE__ == $PROGRAM_NAME
