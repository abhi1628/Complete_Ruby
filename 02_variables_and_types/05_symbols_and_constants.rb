# frozen_string_literal: true

# Lesson 02.05 - Variables, constants and symbols
# Python twin: 05_symbols_and_constants.py

MAX_SPEED = 120 # constants start with a capital letter

def main
  # --- 1. Local variables are snake_case; no declaration keyword ---
  user_name = 'Abhi'
  age = 25
  puts "#{user_name} is #{age}"

  # --- 2. Parallel assignment and swapping ---
  a, b = 1, 2
  a, b = b, a
  puts "after swap a=#{a}, b=#{b}"

  # --- 3. Constants can be reassigned only with a warning; freeze their contents ---
  puts "MAX_SPEED = #{MAX_SPEED}"
  colours = %w[red green].freeze
  puts "colours.frozen? => #{colours.frozen?}"

  # --- 4. Symbols are immutable, interned names ---
  puts ":ruby.object_id == :ruby.object_id => #{:ruby.equal?(:ruby)}"
  puts "'ruby'.equal?('ruby')  (two strings) => #{'ruby'.dup.equal?('ruby'.dup)}"
  puts ":status.to_s => #{:status.to_s.inspect}   'status'.to_sym => #{:status.inspect}"

  # --- 5. Symbols are the usual hash keys ---
  person = { name: 'Matz', lang: :ruby }
  puts "person[:name] => #{person[:name]}"

  # --- 6. Variable scopes by prefix ---
  puts '$global, @instance, @@class_var, CONSTANT, local'
end

main if __FILE__ == $PROGRAM_NAME
