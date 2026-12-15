# frozen_string_literal: true

# Lesson 05.02 - Area (and perimeter) of a rectangle
# Original: area_of_rectangle.rb
# Python twin: 02_area_of_rectangle.py
# Run: ruby 05_operators/02_area_of_rectangle.rb 7.5 4
#
# Improvement: the original used to_i, so 7.5 became 7. We use Float() and
# reject negative sides.

def rectangle_area(length, breadth)
  raise ArgumentError, 'sides must be non-negative' if length.negative? || breadth.negative?

  length * breadth
end

def rectangle_perimeter(length, breadth) = 2 * (length + breadth)

def main(args = ARGV)
  l = Float(args.fetch(0, '7.5'))
  b = Float(args.fetch(1, '4'))
  puts "The area of rectangle is #{l} x #{b} = #{rectangle_area(l, b)}"
  puts "The perimeter is 2 x (#{l} + #{b}) = #{rectangle_perimeter(l, b)}"
  puts "The diagonal is #{Math.hypot(l, b).round(3)}"
rescue ArgumentError => e
  warn "Error: #{e.message}"
end

main if __FILE__ == $PROGRAM_NAME
