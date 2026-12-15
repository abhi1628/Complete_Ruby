# frozen_string_literal: true

# Lesson 09.02 - Transforming arrays
# Python twin: 02_array_methods.py

def second_largest(numbers) = numbers.uniq.max(2)[1]

def running_total(numbers) = numbers.each_with_object([]) { |n, acc| acc << ((acc.last || 0) + n) }

def main
  nums = [4, 9, 1, 9, 7, 2]
  # --- 1. Sorting ---
  puts "sort=#{nums.sort} desc=#{nums.sort { |a, b| b <=> a }} max=#{nums.max} min(2)=#{nums.min(2)}"
  # --- 2. Unique, compact, flatten ---
  puts "uniq=#{nums.uniq} compact=#{[1, nil, 2].compact} flatten=#{[1, [2, [3]]].flatten}"
  # --- 3. map / select / reject / partition ---
  puts "map=#{nums.map { |n| n * 10 }} select=#{nums.select(&:odd?)} reject=#{nums.reject(&:odd?)}"
  evens, odds = nums.partition(&:even?)
  puts "partition => evens #{evens}, odds #{odds}"
  # --- 4. Aggregates ---
  puts "sum=#{nums.sum} count(9)=#{nums.count(9)} tally=#{nums.tally}"
  # --- 5. Bang methods modify in place ---
  copy = nums.dup
  copy.sort!
  copy.uniq!
  puts "after sort!/uniq!: #{copy.inspect}, original untouched: #{nums.inspect}"
  # --- 6. Small algorithms ---
  puts "second_largest=#{second_largest(nums)} running_total=#{running_total([1, 2, 3, 4])}"
  puts "rotate=#{[1, 2, 3].rotate} sample/shuffle exist too; zip=#{[1, 2].zip(%w[a b])}"
end

main if __FILE__ == $PROGRAM_NAME
