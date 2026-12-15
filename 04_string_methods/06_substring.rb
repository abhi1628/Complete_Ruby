# frozen_string_literal: true

# Lesson 04.06 - Substrings and ranges
# Original: substring.rb
# Python twin: 06_substring.py

def main
  text = 'Hello World'

  # --- 1. Inclusive range .. includes the last index ---
  puts "Original string: #{text}"
  puts "text[2..7]  (inclusive) => #{text[2..7].inspect}"

  # --- 2. Exclusive range ... stops before it (like Python's slice) ---
  puts "text[2...7] (exclusive) => #{text[2...7].inspect}"

  # --- 3. start, length form ---
  puts "text[6, 5] => #{text[6, 5].inspect}"

  # --- 4. Endless and beginless ranges ---
  puts "text[6..] => #{text[6..].inspect}   text[..4] => #{text[..4].inspect}   text[-5..] => #{text[-5..].inspect}"

  # --- 5. By pattern or substring ---
  puts "text[/W\\w+/] => #{text[/W\w+/].inspect}   text['lo'] => #{text['lo'].inspect}"

  # --- 6. Helpers ---
  puts "start_with?('He') => #{text.start_with?('He')}  include?('lo W') => #{text.include?('lo W')}"
  puts "delete_prefix('Hello ') => #{text.delete_prefix('Hello ').inspect}"
  puts "reverse => #{text.reverse}   every 2nd char => #{text.chars.each_slice(2).map(&:first).join}"
end

main if __FILE__ == $PROGRAM_NAME
