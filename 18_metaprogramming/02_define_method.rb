# frozen_string_literal: true

# Lesson 18.02 - Generating methods with define_method
# Python twin: 02_define_method.py

class Order
  STATUSES = %i[pending paid shipped cancelled].freeze
  attr_reader :status

  def initialize = @status = :pending

  # Creates paid?, shipped?, ... and paid!, shipped!, ...
  STATUSES.each do |s|
    define_method(:"#{s}?") { status == s }
    define_method(:"#{s}!") { @status = s; self } # rubocop:disable Style/Semicolon
  end
end

# A tiny "macro" like attr_accessor, with validation.
module Validated
  def validated_attr(name, &check)
    define_method(name) { instance_variable_get(:"@#{name}") }
    define_method(:"#{name}=") do |value|
      raise ArgumentError, "invalid #{name}: #{value.inspect}" unless check.call(value)

      instance_variable_set(:"@#{name}", value)
    end
  end
end

class User
  extend Validated

  validated_attr(:age) { |v| v.is_a?(Integer) && v.between?(0, 150) }
  validated_attr(:email) { |v| v.to_s.include?('@') }
end

def main
  order = Order.new
  puts "pending? #{order.pending?}"
  order.paid!
  puts "after paid!: paid? #{order.paid?}, shipped? #{order.shipped?}"
  puts "generated: #{Order.public_instance_methods(false).sort.first(4)}..."
  user = User.new
  user.age = 30
  user.email = 'a@b.c'
  puts "user.age=#{user.age} user.email=#{user.email}"
  begin
    user.age = -5
  rescue ArgumentError => e
    puts e.message
  end
end

main if __FILE__ == $PROGRAM_NAME
