# frozen_string_literal: true

# Lesson 07.07 - break, next, loop and until
# Python twin: 07_loop_control.py

# Return the first number in the list that is divisible by divisor, or nil.
def first_multiple(numbers, divisor)
  numbers.each do |n|
    return n if (n % divisor).zero?
  end
  nil
end

def main
  # --- 1. next skips to the next iteration (Python: continue) ---
  odds = []
  (1..10).each do |i|
    next if i.even?

    odds << i
  end
  puts "odds: #{odds.inspect}"
  # --- 2. break can carry a value out of the loop ---
  found = [3, 8, 11, 20].each { |n| break n if n > 10 }
  puts "first > 10: #{found}"
  # --- 3. loop do ... end runs forever until break ---
  n = 27
  steps = 0
  loop do
    break if n == 1

    n = n.even? ? n / 2 : (3 * n) + 1
    steps += 1
  end
  puts "Collatz steps for 27: #{steps}"
  # --- 4. until is while-not ---
  countdown = 3
  until countdown.zero?
    print countdown, '... '
    countdown -= 1
  end
  puts 'liftoff!'
  # --- 5. begin...end while runs the body at least once ---
  tries = 0
  begin
    tries += 1
  end while tries < 0 # rubocop:disable Lint/Loop
  puts "body ran #{tries} time(s)"
  puts "first_multiple([4, 9, 14], 7) = #{first_multiple([4, 9, 14], 7)}"
end

main if __FILE__ == $PROGRAM_NAME
