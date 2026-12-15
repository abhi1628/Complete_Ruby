# frozen_string_literal: true

# Lesson 15.01 - begin / rescue / else / ensure
# Python twin: 01_begin_rescue_ensure.py

def parse_age(text)
  age = Integer(text)
  raise ArgumentError, "age can't be negative" if age.negative?

  age
rescue ArgumentError, TypeError => e # a method body is an implicit begin block
  "invalid (#{e.class}: #{e.message.lines.first.strip})"
end

def divide(a, b)
  result = nil
  begin
    result = a / b
  rescue ZeroDivisionError => e
    puts "  rescue: #{e.message}"
  else
    puts '  else: no error happened'
  ensure
    puts '  ensure: always runs (close files, release locks...)'
  end
  result
end

def main
  ['42', '-1', 'abc', nil].each { |t| puts "parse_age(#{t.inspect}) => #{parse_age(t)}" }
  puts "divide(10, 2) => #{divide(10, 2)}"
  puts "divide(1, 0) => #{divide(1, 0).inspect}"
  # Inline rescue modifier (use sparingly; it rescues StandardError)
  value = Integer('oops') rescue 0 # rubocop:disable Style/RescueModifier
  puts "inline rescue => #{value}"
  # Exception hierarchy
  puts "ZeroDivisionError.ancestors: #{ZeroDivisionError.ancestors.take_while { |c| c != Object }.inspect}"
end

main if __FILE__ == $PROGRAM_NAME
