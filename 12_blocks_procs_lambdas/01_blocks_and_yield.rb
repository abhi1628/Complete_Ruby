# frozen_string_literal: true

# Lesson 12.01 - Blocks and yield
# Python twin: 01_blocks_and_yield.py

# yield runs the block the caller passed in.
def twice
  yield
  yield
end

# Values passed to yield become block parameters; the block's value comes back.
def map_numbers(numbers)
  result = []
  numbers.each { |n| result << yield(n) }
  result
end

# block_given? lets a block be optional.
def greet(name)
  text = "Hello, #{name}"
  block_given? ? yield(text) : text
end

# A classic use: setup / teardown around the caller's code.
def timed(label)
  start = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  result = yield
  elapsed = Process.clock_gettime(Process::CLOCK_MONOTONIC) - start
  puts "#{label} took #{(elapsed * 1000).round(2)} ms"
  result
end

def main
  twice { puts 'Ruby!' }
  puts map_numbers([1, 2, 3]) { |n| n * n }.inspect
  puts greet('Matz')
  puts greet('Guido', &:upcase)
  total = timed('sum of 1..1_000_000') { (1..1_000_000).sum }
  puts "total=#{total}"
  # Two block syntaxes: { } for one-liners, do...end for multi-line
  [1, 2].each do |n|
    puts "do/end block got #{n}"
  end
end

main if __FILE__ == $PROGRAM_NAME
