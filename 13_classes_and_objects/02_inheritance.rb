# frozen_string_literal: true

# Lesson 13.02 - Inheritance and super
# Python twin: 02_inheritance.py

class Shape
  attr_reader :name

  def initialize(name) = @name = name

  def area = raise(NotImplementedError, "#{self.class} must implement area")

  def to_s = "#{name} with area #{area.round(2)}"
end

class Circle < Shape
  def initialize(radius)
    super('circle') # pass arguments to the parent's initialize
    @radius = radius
  end

  def area = Math::PI * (@radius**2)
end

class Rectangle < Shape
  def initialize(width, height, name = 'rectangle')
    super(name)
    @width = width
    @height = height
  end

  def area = @width * @height
end

class Square < Rectangle
  def initialize(side) = super(side, side, 'square')

  def to_s = "#{super} (a special rectangle)" # bare super reuses the parent's method
end

def main
  shapes = [Circle.new(1), Rectangle.new(2, 3), Square.new(4)]
  shapes.each { |s| puts s }
  puts "total area: #{shapes.sum(&:area).round(2)}"
  puts "Square.ancestors: #{Square.ancestors.take(4).inspect}"
  puts "Square.superclass: #{Square.superclass}, is_a?(Shape): #{Square.new(1).is_a?(Shape)}"
  begin
    Shape.new('blob').area
  rescue NotImplementedError => e
    puts "NotImplementedError: #{e.message}"
  end
end

main if __FILE__ == $PROGRAM_NAME
