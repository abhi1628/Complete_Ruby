# frozen_string_literal: true

# Lesson 10.01 - Hash basics
# Python twin: 01_hash_basics.py

def main
  # --- 1. Symbol keys use the short syntax ---
  person = { name: 'Abhi', age: 25, langs: %w[ruby python] }
  puts person.inspect
  # --- 2. String (or any) keys use => ---
  capitals = { 'India' => 'New Delhi', 'Japan' => 'Tokyo' }
  puts capitals['India']
  # --- 3. Missing keys return nil; fetch raises or takes a default ---
  puts "person[:email] => #{person[:email].inspect}"
  puts "person.fetch(:email, 'n/a') => #{person.fetch(:email, 'n/a')}"
  begin
    person.fetch(:email)
  rescue KeyError => e
    puts "fetch without default: #{e.class}"
  end
  # --- 4. Add, update, delete ---
  person[:city] = 'Pune'
  person[:age] += 1
  removed = person.delete(:langs)
  puts "#{person.inspect} (removed #{removed.inspect})"
  # --- 5. Questions and views ---
  puts "key?(:city)=#{person.key?(:city)} value?('Pune')=#{person.value?('Pune')} size=#{person.size}"
  puts "keys=#{person.keys} values=#{person.values}"
  # --- 6. Merge (later wins) and dig into nested data ---
  defaults = { theme: 'dark', font: 12 }
  puts defaults.merge(font: 14).inspect
  config = { db: { primary: { host: 'localhost' } } }
  puts "dig => #{config.dig(:db, :primary, :host)}  missing => #{config.dig(:db, :replica, :host).inspect}"
  # --- 7. Hashes keep insertion order ---
  puts({ b: 2, a: 1 }.keys.inspect)
end

main if __FILE__ == $PROGRAM_NAME
