# frozen_string_literal: true

# Lesson 03.03 - Printing quotes inside strings
# Original: print_quoted_string.rb
# Python twin: 03_print_quoted_string.py

def main
  # --- 1. Escape the quote ---
  str1 = '"Hello World"'
  puts "String is: #{str1}"

  # --- 2. Use the other quote type ---
  str2 = '"Hello World"'
  puts "String is: #{str2}"

  # --- 3. Percent literal: any delimiter you like ---
  str3 = %("Hello" and 'World')
  puts "String is: #{str3}"

  # --- 4. inspect adds quotes for you ---
  puts "String is: #{'Hello World'.inspect}"

  # --- 5. Heredoc: quotes need no escaping at all ---
  puts <<~QUOTE
    She said "Ruby's great" and he said 'Python too'.
  QUOTE
end

main if __FILE__ == $PROGRAM_NAME
