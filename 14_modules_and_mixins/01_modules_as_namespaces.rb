# frozen_string_literal: true

# Lesson 14.01 - Modules as namespaces and function libraries
# Python twin: 01_modules_as_namespaces.py

module Geometry
  PI_APPROX = 3.14159

  # module_function makes these callable as Geometry.circle_area
  module_function

  def circle_area(r) = PI_APPROX * r * r

  def deg_to_rad(deg) = deg * Math::PI / 180

  # Nested class inside the namespace
  class Vector
    attr_reader :x, :y

    def initialize(x, y)
      @x = x
      @y = y
    end

    def length = Math.hypot(x, y)
  end
end

module Units
  module Length
    def self.km_to_miles(km) = km * 0.621371
  end
end

def main
  puts "Geometry.circle_area(2) = #{Geometry.circle_area(2)}"
  puts "Geometry::PI_APPROX = #{Geometry::PI_APPROX}"
  puts "Geometry::Vector.new(3, 4).length = #{Geometry::Vector.new(3, 4).length}"
  puts "Units::Length.km_to_miles(10) = #{Units::Length.km_to_miles(10).round(2)}"
  puts "deg_to_rad(180) = #{Geometry.deg_to_rad(180)}"
  # Ruby's standard library is organised the same way:
  puts "File::SEPARATOR=#{File::SEPARATOR} Math.sqrt(2)=#{Math.sqrt(2).round(4)}"
end

main if __FILE__ == $PROGRAM_NAME
