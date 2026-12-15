# frozen_string_literal: true

# Lesson 10.02 - Iterating and transforming hashes
# Python twin: 02_iteration_and_transforms.py

SCORES = { 'asha' => 82, 'ravi' => 67, 'meera' => 95, 'john' => 58 }.freeze

def passed(scores, mark = 60) = scores.select { |_, s| s >= mark }

def invert_grouped(hash) = hash.each_with_object(Hash.new { |h, k| h[k] = [] }) { |(k, v), acc| acc[v] << k }

def main
  # --- 1. each yields key and value ---
  SCORES.each { |name, score| puts "#{name.ljust(6)} #{score}" }
  # --- 2. select / reject / filter_map ---
  puts "passed: #{passed(SCORES)}"
  puts "failed names: #{SCORES.filter_map { |n, s| n if s < 60 }}"
  # --- 3. transform_values / transform_keys ---
  puts SCORES.transform_values { |s| s >= 60 ? :pass : :fail }.inspect
  puts SCORES.transform_keys(&:capitalize).inspect
  # --- 4. Sorting returns an array of pairs; to_h turns it back ---
  puts SCORES.sort_by { |_, s| -s }.to_h.inspect
  puts "top: #{SCORES.max_by { |_, s| s }.inspect}"
  # --- 5. Build hashes from arrays ---
  puts %w[a b c].zip([1, 2, 3]).to_h.inspect
  puts %w[apple avocado banana].group_by { |w| w[0] }.inspect
  puts %w[x y].to_h { |k| [k, k.upcase] }.inspect
  # --- 6. Invert ---
  puts invert_grouped({ a: 1, b: 2, c: 1 }).inspect
end

main if __FILE__ == $PROGRAM_NAME
