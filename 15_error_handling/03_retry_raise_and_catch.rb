# frozen_string_literal: true

# Lesson 15.03 - retry, raise, and catch/throw
# Python twin: 03_retry_raise_and_catch.py

class FlakyService
  def initialize(failures) = @failures = failures

  def call
    if @failures.positive?
      @failures -= 1
      raise IOError, 'temporary network glitch'
    end
    'OK'
  end
end

def with_retries(max_attempts)
  attempts = 0
  begin
    attempts += 1
    yield attempts
  rescue IOError => e
    puts "  attempt #{attempts} failed: #{e.message}"
    retry if attempts < max_attempts
    raise
  end
end

# catch/throw is NOT error handling: it is a labelled jump out of nested loops.
def find_pair(numbers, target)
  catch(:found) do
    numbers.each_with_index do |a, i|
      numbers[(i + 1)..].each { |b| throw :found, [a, b] if a + b == target }
    end
    nil
  end
end

def main
  service = FlakyService.new(2)
  puts "result: #{with_retries(3) { service.call }}"
  begin
    with_retries(2) { FlakyService.new(5).call }
  rescue IOError => e
    puts "gave up: #{e.message}"
  end
  puts "find_pair => #{find_pair([3, 9, 4, 7], 11).inspect}"
end

main if __FILE__ == $PROGRAM_NAME
