# frozen_string_literal: true

# Lesson 01.02 - Escape characters
# Original: escape_chars.rb
# Python twin: 02_escape_chars.py
#
#   \t  tab           \n  newline
#   \b  backspace     \r  carriage return
#   \\  backslash     \"  double quote
#   \u  unicode       \e  escape (ANSI colours)

def main
  # --- 1. Common escapes (only work in DOUBLE-quoted strings) ---
  puts "Hello\tworld"
  puts "Hello\b\b\b world"   # the terminal moves the cursor back 3 places
  puts "Hello\rworld"        # \r returns to column 0, so "world" overwrites "Hello"
  puts "1:Hello\n2:World"

  # --- 2. Single quotes keep backslashes literally (except \\ and \') ---
  puts 'Hello\tworld'
  puts 'It\'s a single-quoted string'

  # --- 3. Unicode escapes ---
  puts "Ruby ❤ Python  \u{1F48E}"

  # --- 4. inspect shows the escapes instead of applying them ---
  p "Hello\tworld\n"
end

main if __FILE__ == $PROGRAM_NAME
