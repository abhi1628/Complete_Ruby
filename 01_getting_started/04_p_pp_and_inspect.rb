# frozen_string_literal: true

# Lesson 01.04 - p, pp, inspect and comments
# Python twin: 04_p_pp_and_inspect.py

# This is a single-line comment.
=begin
This is a block comment. It must start at column 0.
Most Ruby code uses several # lines instead.
=end

def main
  data = { name: 'Ruby', year: 1995, tags: %w[dynamic oop], creator: 'Matz' }

  # --- 1. puts calls to_s (human-friendly) ---
  puts 'puts:'
  puts 42, nil.to_s.empty?, 'text'

  # --- 2. p calls inspect (developer-friendly) and RETURNS its argument ---
  puts 'p:'
  result = p('text')
  puts "p returned #{result.inspect}"

  # --- 3. pp pretty-prints big structures across lines ---
  puts 'pp:'
  pp data

  # --- 4. Custom inspect / to_s ---
  point = Struct.new(:x, :y) do
    def to_s = "(#{x}, #{y})"
  end.new(1, 2)
  puts "to_s:    #{point}"
  puts "inspect: #{point.inspect}"
end

main if __FILE__ == $PROGRAM_NAME
