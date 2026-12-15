# frozen_string_literal: true

# Lesson 17.02 - Lazy enumerators and infinite sequences
# Python twin: 02_lazy_enumerators.py

def primes
  Enumerator.new do |y|
    found = []
    2.step do |n|
      next if found.any? { |p| (n % p).zero? }

      found << n
      y << n
    end
  end
end

# First n numbers that are both triangular and even, without building huge arrays.
def even_triangulars(count) = (1..).lazy.map { |n| n * (n + 1) / 2 }.select(&:even?).first(count)

def main
  puts "first 10 primes: #{primes.take(10)}"
  puts "even triangular numbers: #{even_triangulars(6)}"
  # Without lazy, (1..Float::INFINITY).map would never finish.
  squares = (1..Float::INFINITY).lazy.map { |n| n * n }
  puts "squares > 500, first 3: #{squares.reject { |s| s <= 500 }.first(3)}"
  # External iteration with next
  e = %w[a b c].each
  puts "next: #{e.next}, #{e.next}, #{e.next}"
  begin
    e.next
  rescue StopIteration
    puts 'StopIteration raised at the end (same name as in Python!)'
  end
  puts "chunk_while (runs): #{[1, 2, 3, 7, 8, 10].chunk_while { |a, b| b == a + 1 }.to_a}"
  puts "Enumerator.produce: #{Enumerator.produce(1) { |x| x * 3 }.take(5)}"
end

main if __FILE__ == $PROGRAM_NAME
