# frozen_string_literal: true

# Lesson 03.01 - Creating strings
# Original: creating_strings.rb
# Python twin: 01_creating_strings.py
#
# Fix: the original showed '''Triple quote string''' as if Ruby had triple
# quotes like Python. It does not: Ruby reads '' 'Triple quote string' '' as
# three adjacent literals that get joined. Multi-line text uses a heredoc.

def main
  # --- 1. Single and double quotes ---
  str1 = 'Hello World'
  str2 = 'Hello India'
  puts str1, str2

  # --- 2. "Triple quotes" are really adjacent-literal concatenation ---
  sneaky = '''Triple quote string''' # rubocop:disable Lint/ImplicitStringConcatenation
  puts "#{sneaky.inspect} is just #{('' + 'Triple quote string' + '').inspect}"

  # --- 3. Multi-line strings: the squiggly heredoc strips leading indentation ---
  poem = <<~TEXT
    Ruby is a gem,
    Python is a snake,
    both are fun to learn.
  TEXT
  puts poem

  # --- 4. Percent literals avoid escaping quotes ---
  puts %q(Single-quoted: 'no #{interpolation}')
  puts %Q(Double-quoted: "1 + 1 = #{1 + 1}")
  puts %w[word array literal].inspect

  # --- 5. Other constructors ---
  puts String.new('copy') # String.new always returns a mutable copy
  puts 'ab' * 3
  puts 65.chr + 'BC'
end

main if __FILE__ == $PROGRAM_NAME
