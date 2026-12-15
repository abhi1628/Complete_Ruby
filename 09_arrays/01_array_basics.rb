# frozen_string_literal: true

# Lesson 09.01 - Array basics
# Python twin: 01_array_basics.py

def main
  # --- 1. Creating arrays ---
  nums = [5, 3, 8, 1]
  words = %w[ruby python go]
  zeros = Array.new(3, 0)
  squares = Array.new(5) { |i| i * i }
  puts nums.inspect, words.inspect, zeros.inspect, squares.inspect
  # --- 2. Reading: out-of-range index gives nil, fetch raises ---
  puts "first=#{nums.first} last=#{nums.last} nums[1]=#{nums[1]} nums[10]=#{nums[10].inspect}"
  puts "nums.fetch(10, :none) => #{nums.fetch(10, :none)}"
  # --- 3. Adding and removing ---
  nums << 13            # append (push)
  nums.unshift(0)       # prepend
  popped = nums.pop     # remove last
  shifted = nums.shift  # remove first
  puts "after push/unshift/pop/shift: #{nums.inspect} (popped #{popped}, shifted #{shifted})"
  nums.insert(2, 99)
  nums.delete(99)       # by value
  nums.delete_at(0)     # by index
  puts "after insert/delete: #{nums.inspect}"
  # --- 4. Questions ---
  puts "include?(8)=#{nums.include?(8)} index(8)=#{nums.index(8)} empty?=#{nums.empty?} size=#{nums.size}"
  # --- 5. Combining ---
  puts "[1, 2] + [3] = #{[1, 2] + [3]}, [1, 2, 2, 3] - [2] = #{[1, 2, 2, 3] - [2]}, [1, 2] * 2 = #{[1, 2] * 2}"
  puts "[1, 2] & [2, 3] = #{[1, 2] & [2, 3]}, [1, 2] | [2, 3] = #{[1, 2] | [2, 3]}"
  # --- 6. Arrays hold references ---
  grid = Array.new(2) { [] } # NOT Array.new(2, []), which shares one inner array
  grid[0] << :x
  puts "grid = #{grid.inspect}"
end

main if __FILE__ == $PROGRAM_NAME
