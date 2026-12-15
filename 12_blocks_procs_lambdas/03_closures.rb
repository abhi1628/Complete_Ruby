# frozen_string_literal: true

# Lesson 12.03 - Closures
# Python twin: 03_closures.py

# Returns a lambda that remembers (and changes) its own count.
def make_counter(start = 0)
  count = start
  -> { count += 1 }
end

def make_multiplier(factor) = ->(x) { x * factor }

# Simple memoize wrapper built from a closure over a Hash.
def memoize(fn)
  cache = {}
  ->(arg) { cache.key?(arg) ? cache[arg] : (cache[arg] = fn.call(arg)) }
end

def main
  counter = make_counter
  3.times { counter.call }
  puts "counter after 3 calls: #{counter.call}"
  other = make_counter(100)
  puts "independent counter: #{other.call}"
  triple = make_multiplier(3)
  puts "triple.(7)=#{triple.call(7)}"
  calls = 0
  slow_square = lambda do |x|
    calls += 1
    x * x
  end
  fast = memoize(slow_square)
  4.times { fast.call(9) }
  puts "memoized result=#{fast.call(9)}, real calls=#{calls}"
  # Blocks see and can change outer local variables
  total = 0
  [1, 2, 3].each { |n| total += n }
  puts "total=#{total}"
end

main if __FILE__ == $PROGRAM_NAME
