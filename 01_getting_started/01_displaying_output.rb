# frozen_string_literal: true

# Lesson 01.01 - Displaying output
# Original: displaying_output.rb
# Python twin: 01_displaying_output.py
# Run: ruby 01_getting_started/01_displaying_output.rb

def main
  # --- 1. puts adds a newline after each argument ---
  puts 'This is my first program in Ruby'
  puts 'Hello World! This is Ruby.'

  # --- 2. print does NOT add a newline ---
  print 'Hello World! This is Ruby. '
  print "Ruby is fun like Python\n" # we add "\n" ourselves (the original forgot it)

  # --- 3. puts with several arguments prints one per line ---
  puts 'one', 'two', 'three'

  # --- 4. puts with an array prints each element on its own line ---
  puts %w[red green blue]

  # --- 5. $stdout.write returns the number of bytes written ---
  bytes = $stdout.write("written with $stdout.write\n")
  puts "That call wrote #{bytes} bytes"
end

main if __FILE__ == $PROGRAM_NAME

=begin
Key points
1. puts and print both write to standard output.
2. Single and double quotes both make strings (only double quotes interpolate).
3. print keeps the cursor on the same line, puts starts a new line.
=end
