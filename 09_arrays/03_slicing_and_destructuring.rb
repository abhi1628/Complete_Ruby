# frozen_string_literal: true

# Lesson 09.03 - Slicing, destructuring and splat
# Python twin: 03_slicing_and_destructuring.py

def min_max_avg(numbers) = [numbers.min, numbers.max, numbers.sum.fdiv(numbers.size)]

def main
  letters = %w[a b c d e f g]
  # --- 1. Slices ---
  puts "letters[1..3]=#{letters[1..3]} letters[1, 3]=#{letters[1, 3]} letters[-2..]=#{letters[-2..]}"
  puts "take(2)=#{letters.take(2)} drop(5)=#{letters.drop(5)} each_slice(3)=#{letters.each_slice(3).to_a}"
  puts "values_at(0, 2, 4)=#{letters.values_at(0, 2, 4)} every 2nd=#{letters.each_slice(2).map(&:first)}"
  # --- 2. Destructuring ---
  first, second, *rest = letters
  puts "first=#{first} second=#{second} rest=#{rest}"
  *init, last = letters
  puts "init=#{init} last=#{last}"
  head, (inner_a, inner_b) = [1, [2, 3]]
  puts "nested: head=#{head} inner=#{inner_a},#{inner_b}"
  # --- 3. Multiple return values are arrays ---
  low, high, avg = min_max_avg([3, 9, 6])
  puts "low=#{low} high=#{high} avg=#{avg}"
  # --- 4. Splat in calls and literals ---
  puts "max of splat: #{[[4, 1, 8].max, 2, 3].max}"
  combined = [0, *letters.first(2), *1..3]
  puts "combined=#{combined}"
  # --- 5. Block parameters destructure pairs automatically ---
  [[1, 'one'], [2, 'two']].each { |num, word| puts "#{num} -> #{word}" }
end

main if __FILE__ == $PROGRAM_NAME
