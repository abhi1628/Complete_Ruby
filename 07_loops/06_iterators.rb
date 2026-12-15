# frozen_string_literal: true

# Lesson 07.06 - Iterators: the Ruby way to loop
# Python twin: 06_iterators.py
#
# Ruby programmers rarely write for/while. They call methods that take a block.

def main
  # --- 1. times ---
  3.times { |i| print "times #{i}  " }
  puts
  # --- 2. upto / downto / step ---
  1.upto(4) { |i| print i, ' ' }
  5.downto(1) { |i| print i, ' ' }
  0.step(1, 0.25) { |x| print x, ' ' }
  puts
  # --- 3. each and each_with_index ---
  %w[ruby python go].each_with_index { |lang, i| puts "#{i + 1}. #{lang}" }
  # --- 4. each on a hash yields key and value ---
  { ruby: 1995, python: 1991 }.each { |lang, year| puts "#{lang} appeared in #{year}" }
  # --- 5. Iterators without a block return an Enumerator you can chain ---
  enum = %w[a b c].each_with_index
  puts enum.map { |ch, i| ch * (i + 1) }.inspect
  # --- 6. loop with an external enumerator ---
  fib = Enumerator.new do |y|
    a, b = 0, 1
    loop do
      y << a
      a, b = b, a + b
    end
  end
  puts "first 10 Fibonacci: #{fib.take(10).inspect}"
end

main if __FILE__ == $PROGRAM_NAME
