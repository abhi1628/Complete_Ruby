# frozen_string_literal: true

# Lesson 04.02 - ==, eql?, equal? and casecmp?
# Original: compare_str_2.rb
# Python twin: 02_equality_methods.py

def main
  a = +'Hello'
  b = +'hello'
  c = +'Hello'

  # --- 1. eql? is == plus "same class" (matters for numbers) ---
  puts "a.eql?(b) => #{a.eql?(b)}"
  puts "a.eql?(c) => #{a.eql?(c)}"
  puts "1 == 1.0 => #{1 == 1.0},  1.eql?(1.0) => #{1.eql?(1.0)}"

  # --- 2. equal? asks "is it the very same object?" ---
  puts "a.equal?(c) => #{a.equal?(c)} (same text, different objects)"
  puts "a.equal?(a) => #{a.equal?(a)}"

  # --- 3. Case-insensitive comparison ---
  puts "a.casecmp?(b) => #{a.casecmp?(b)}"
  puts "'straße'.casecmp?('STRASSE') => #{'straße'.casecmp?('STRASSE')} (Unicode case folding)"
  puts "a.casecmp(b) => #{a.casecmp(b)} (returns -1/0/1 like <=>)"
end

main if __FILE__ == $PROGRAM_NAME
