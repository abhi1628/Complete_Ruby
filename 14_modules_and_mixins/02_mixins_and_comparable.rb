# frozen_string_literal: true

# Lesson 14.02 - Mixins: include, extend, Comparable
# Python twin: 02_mixins_and_comparable.py

module Greetable
  def greet = "Hi, I'm #{name}"
end

module Describable
  def describe = "#{self.class.name.downcase} #{name}"
end

module Countable # used with extend: adds CLASS methods
  def instances = @instances ||= 0

  def track! = @instances = instances + 1
end

class Version
  include Comparable # define <=> and get <, >, ==, between?, clamp, sort

  attr_reader :parts

  def initialize(text) = @parts = text.split('.').map(&:to_i)

  def <=>(other) = parts <=> other.parts

  def to_s = parts.join('.')
end

class Person
  include Greetable
  include Describable
  extend Countable

  attr_reader :name

  def initialize(name)
    @name = name
    self.class.track!
  end
end

def main
  ana = Person.new('Ana')
  Person.new('Bo')
  puts ana.greet, ana.describe
  puts "Person.instances = #{Person.instances}"
  puts "Person.ancestors = #{Person.ancestors.take(4).inspect}"
  versions = %w[1.10.0 1.2.9 1.2.10 0.9].map { |v| Version.new(v) }
  puts "sorted: #{versions.sort.join(', ')}"
  puts "Version.new('3.4') > Version.new('3.3.9'): #{Version.new('3.4') > Version.new('3.3.9')}"
  puts "max: #{versions.max}"
end

main if __FILE__ == $PROGRAM_NAME
