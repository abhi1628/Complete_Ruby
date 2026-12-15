# frozen_string_literal: true

# Lesson 04.04 - String length
# Original: string_length.rb ("sting" typo fixed)
# Python twin: 04_string_length.py

def length_without_spaces(text) = text.delete(' ').length

def main
  text = 'Hello World'

  # --- 1. length (alias size) counts characters ---
  puts "Length of the string with spaces is: #{text.length}"

  # --- 2. delete removes every listed character ---
  puts "Length of the string without spaces is: #{length_without_spaces(text)}"

  # --- 3. Count any whitespace with a regex ---
  puts "Without any whitespace: #{"a b\tc\n".gsub(/\s/, '').length}"

  # --- 4. Characters vs bytes ---
  word = 'नमस्ते'
  puts "#{word}: #{word.length} chars, #{word.bytesize} bytes, #{word.grapheme_clusters.length} graphemes"
end

main if __FILE__ == $PROGRAM_NAME
