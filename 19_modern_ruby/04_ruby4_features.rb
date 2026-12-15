# frozen_string_literal: true

# Requires: Ruby 4.0+
# Lesson 19.04 - What's new in Ruby 4.0 (released 25 Dec 2025)
# Python twin: 04_ruby4_features.py

def main
  # --- 1. Set is now a core class (no require, no autoload) ---
  tags = Set[:ruby, :python, :ruby]
  puts "Set is core: #{tags.size} unique tags, class #{tags.class}"

  # --- 2. Array#rfind: search from the end without reversing ---
  readings = [3, 8, 5, 12, 7]
  puts "last even reading: #{readings.rfind(&:even?)}"

  # --- 3. Logical operators may START a continuation line (like a leading .method) ---
  ok = readings.all?(&:positive?)
    && readings.size > 3
    && !readings.include?(0)
  puts "multi-line condition: #{ok}"

  # --- 4. Ractor::Port and Ractor#value for parallel work (still experimental) ---
  puts 'Ractors: Ractor.new { ... }.value returns the result (see the README note)'

  # --- 5. ZJIT: the new method-based JIT, enable with ruby --zjit ---
  puts "ZJIT available? #{defined?(RubyVM::ZJIT) ? 'yes' : 'no'}"
end

main if __FILE__ == $PROGRAM_NAME
