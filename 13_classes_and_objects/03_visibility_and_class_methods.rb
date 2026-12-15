# frozen_string_literal: true

# Lesson 13.03 - public / private / protected, class methods, operator overloading
# Python twin: 03_visibility_and_class_methods.py

class Money
  include Comparable

  attr_reader :cents

  def self.from_rupees(amount) = new((amount * 100).round) # class method (factory)

  def initialize(cents) = @cents = cents

  def +(other) = Money.new(cents + other.cents)

  def <=>(other) = cents <=> other.cents

  def richer_than?(other) = raw_cents > other.raw_cents # protected method called on another instance

  def to_s = "Rs #{whole}.#{format('%02d', fraction)}"

  protected

  def raw_cents = @cents

  private

  def whole = cents / 100

  def fraction = cents % 100
end

def main
  a = Money.from_rupees(12.5)
  b = Money.new(799)
  puts "a=#{a} b=#{b} a+b=#{a + b}"
  puts "a > b: #{a > b}, [a, b].max: #{[a, b].max}, a.clamp(b, b): #{a.clamp(b, b)}"
  puts "a.richer_than?(b): #{a.richer_than?(b)}"
  begin
    a.whole
  rescue NoMethodError => e
    puts "private: #{e.message.lines.first.strip}"
  end
  begin
    a.raw_cents
  rescue NoMethodError => e
    puts "protected: #{e.message.lines.first.strip}"
  end
  puts "send bypasses visibility (use with care): #{a.send(:whole)}"
end

main if __FILE__ == $PROGRAM_NAME
