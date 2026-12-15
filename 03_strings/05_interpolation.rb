# frozen_string_literal: true

# Lesson 03.05 - String interpolation
# Original: interpolation.rb
# Python twin: 05_interpolation.py
# Run: ruby 03_strings/05_interpolation.rb 6 7

def product_line(a, b) = "#{a} * #{b} = #{a * b}"

def main(args = ARGV)
  a = Integer(args.fetch(0, '6'))
  b = Integer(args.fetch(1, '7'))

  # --- 1. Any expression goes inside #{} ---
  puts 'The product of'
  puts product_line(a, b)

  # --- 2. Variables ---
  lang = 'Ruby'
  puts "Learning #{lang} is fun"

  # --- 3. Method calls and conditionals inside #{} ---
  puts "#{lang.upcase} has #{lang.length} letters and is #{lang.length > 3 ? 'long' : 'short'}"

  # --- 4. to_s is called automatically ---
  puts "Array: #{[1, 2]}, nil: '#{nil}', symbol: #{:sym}"
end

main if __FILE__ == $PROGRAM_NAME
