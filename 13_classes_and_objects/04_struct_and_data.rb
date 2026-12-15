# frozen_string_literal: true

# Lesson 13.04 - Struct and Data (Ruby 3.2+)
# Python twin: 04_struct_and_data.py

# Struct: quick mutable record with accessors, ==, to_a, and keyword init
Point = Struct.new(:x, :y) do
  def distance_to(other) = Math.hypot(x - other.x, y - other.y)
end

# Data: immutable value object (Ruby 3.2+)
Coord = Data.define(:lat, :lng) do
  def to_s = format('(%.4f, %.4f)', lat, lng)
end

def main
  p1 = Point.new(0, 0)
  p2 = Point.new(x: 3, y: 4)
  puts "p2=#{p2.inspect} distance=#{p1.distance_to(p2)}"
  p1.x = 10
  puts "Struct is mutable: #{p1.inspect}, to_a=#{p1.to_a}, == #{Point.new(10, 0) == p1}"
  x, y = *p2
  puts "destructure: x=#{x} y=#{y}"

  pune = Coord.new(lat: 18.5204, lng: 73.8567)
  puts "Data: #{pune}"
  begin
    pune.instance_variable_set(:@lat, 0)
  rescue FrozenError
    puts 'Data instances are frozen'
  end
  moved = pune.with(lat: 19.0)
  puts "with() returns a copy: #{moved}, original #{pune}"
  case pune
  in { lat: Float => lat } if lat > 0 then puts "northern hemisphere (lat #{lat})"
  end
end

main if __FILE__ == $PROGRAM_NAME
