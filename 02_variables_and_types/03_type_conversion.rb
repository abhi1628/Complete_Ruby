# frozen_string_literal: true

# Lesson 02.03 - Converting between types
# Python twin: 03_type_conversion.py
#
# Ruby has two families of converters:
#   lenient  to_i / to_f / to_s / to_a   -> never raise, may silently give 0
#   strict   Integer() / Float() / String() / Array() -> raise on bad input

# Parse text into an Integer, or return nil when it is not a whole number.
def parse_int(text)
  Integer(text.to_s.strip, exception: false)
end

def main
  # --- 1. Lenient: to_i stops at the first non-digit ---
  %w[42 42abc abc 3.99].each { |s| puts "#{s.inspect}.to_i => #{s.to_i}" }

  # --- 2. Strict: Integer() raises ArgumentError ---
  begin
    Integer('42abc')
  rescue ArgumentError => e
    puts "Integer('42abc') raised #{e.class}: #{e.message}"
  end
  puts "Integer('0x1F') => #{Integer('0x1F')}   Integer('101', 2) => #{Integer('101', 2)}"

  # --- 3. exception: false returns nil instead of raising ---
  ['12', ' 7 ', 'x', nil].each { |s| puts "parse_int(#{s.inspect}) => #{parse_int(s).inspect}" }

  # --- 4. Floats and strings ---
  puts "'3.5'.to_f => #{'3.5'.to_f}   Float('1e3') => #{Float('1e3')}   42.to_s => #{42.to_s.inspect}"
  puts "3.99.to_i => #{3.99.to_i} (truncates)   3.99.round => #{3.99.round}"

  # --- 5. Collections ---
  puts "(1..4).to_a => #{(1..4).to_a}   { a: 1 }.to_a => #{{ a: 1 }.to_a}   [[:k, 2]].to_h => #{[[:k, 2]].to_h}"
  puts "Array(nil) => #{Array(nil)}   Array([1]) => #{Array([1])}   Array(5) => #{Array(5)}"
end

main if __FILE__ == $PROGRAM_NAME
