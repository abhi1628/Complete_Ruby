# frozen_string_literal: true

# Lesson 07.05 - Multiplication table
# Original: print_table.rb
# Python twin: 05_multiplication_table.py
# Run: ruby 07_loops/05_multiplication_table.rb 7 10

def table_rows(num, upto) = (1..upto).map { |i| "#{num} x #{i} = #{num * i}" }

# A full n x n grid, right-aligned.
def grid(size)
  width = (size * size).to_s.length + 1
  (1..size).map { |r| (1..size).map { |c| (r * c).to_s.rjust(width) }.join }
end

def main(args = ARGV)
  num = Integer(args.fetch(0, '7'))
  upto = Integer(args.fetch(1, '10'))
  puts table_rows(num, upto)
  puts
  puts grid(5)
end

main if __FILE__ == $PROGRAM_NAME
