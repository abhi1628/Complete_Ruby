# frozen_string_literal: true

# Lesson 04.01 - Comparing strings with ==
# Original: compare_str_1.rb
# Python twin: 01_compare_strings.py
#
# Cleanup: the original used Str1/Str2/Str3, which are CONSTANTS in Ruby
# (any name starting with a capital letter). Plain variables are snake_case.

def same_text?(a, b) = a == b

def main
  str1 = 'Hello'
  str2 = 'hello'
  str3 = 'Hello'

  # --- 1. == compares content, case-sensitively ---
  puts "str1 and str2 are #{same_text?(str1, str2) ? 'equal' : 'not equal'}"
  puts "str1 and str3 are #{same_text?(str1, str3) ? 'equal' : 'not equal'}"

  # --- 2. != is the negation ---
  puts "str1 != str2 => #{str1 != str2}"

  # --- 3. <=> orders strings (-1, 0, 1), used by sort ---
  puts "'apple' <=> 'banana' => #{'apple' <=> 'banana'}"
  puts "'Zebra' < 'apple' => #{'Zebra' < 'apple'} (uppercase sorts first)"
  puts %w[pear Apple banana].sort.inspect
  puts %w[pear Apple banana].sort_by(&:downcase).inspect
end

main if __FILE__ == $PROGRAM_NAME
