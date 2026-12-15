# frozen_string_literal: true

# Lesson 02.01 - Finding the type of a value
# Original: find_datatype.rb
# Python twin: 01_find_datatype.py
#
# Bug fixed: the original used 123.respond_to?(:to_i) to decide "is this an
# Integer?". Strings, Floats and nil also respond to to_i, so that check says
# true for "abc" too. Use is_a?/instance_of? (or case/when) to test a type,
# and respond_to? to test a capability (duck typing).

# Describe a value the way a beginner would say it.
def type_name(value)
  case value
  when Integer then 'integer'
  when Float then 'float'
  when String then 'string'
  when Symbol then 'symbol'
  when nil then 'nil'
  when true, false then 'boolean'
  when Array then 'array'
  when Hash then 'hash'
  else value.class.name.downcase
  end
end

def main
  # --- 1. .class ---
  a = 'Ruby!'
  b = 123
  puts "The datatype of #{a.inspect} is #{a.class}"
  puts "The datatype of #{b.inspect} is #{b.class}"

  # --- 2. instance_of? (exact class) vs is_a? (class or ancestor) ---
  puts "'Ruby'.instance_of?(String)  -> #{'Ruby'.instance_of?(String)}"
  puts "123.instance_of?(Numeric)    -> #{123.instance_of?(Numeric)}"
  puts "123.is_a?(Numeric)           -> #{123.is_a?(Numeric)}"

  # --- 3. respond_to? tests a capability, not a type ---
  puts "123.respond_to?(:to_i)       -> #{123.respond_to?(:to_i)}"
  puts "'abc'.respond_to?(:to_i)     -> #{'abc'.respond_to?(:to_i)}  (so it can't mean 'is an Integer')"

  # --- 4. Everything is an object, even nil and true ---
  [42, 3.14, 'hi', :sym, nil, true, [1], { a: 1 }, 1..3].each do |v|
    puts format('%-10<v>s -> %<t>s (%<c>s)', v: v.inspect, t: type_name(v), c: v.class)
  end

  # --- 5. Ancestors show the class hierarchy ---
  puts "Integer.ancestors: #{Integer.ancestors.take(4).inspect}"
end

main if __FILE__ == $PROGRAM_NAME
