# frozen_string_literal: true

# Lesson 17.03 - each_slice, each_cons, zip, product, combination
# Python twin: 03_slices_windows_and_zip.py

def moving_average(values, window) = values.each_cons(window).map { |w| w.sum.fdiv(window).round(2) }

def main
  temps = [21, 23, 26, 24, 22, 27, 30]
  puts "each_slice(3): #{temps.each_slice(3).to_a}"
  puts "each_cons(3):  #{temps.each_cons(3).to_a}"
  puts "moving average: #{moving_average(temps, 3)}"
  puts "day-to-day change: #{temps.each_cons(2).map { |a, b| b - a }}"
  days = %w[Mon Tue Wed]
  puts "zip: #{days.zip(temps)}"
  puts "zip to hash: #{days.zip(temps).to_h}"
  puts "transpose: #{[[1, 2, 3], [4, 5, 6]].transpose}"
  puts "product: #{%w[S M].product(%w[red blue]).map(&:join)}"
  puts "combination(2): #{%w[a b c].combination(2).map(&:join)}"
  puts "permutation(2): #{%w[a b c].permutation(2).count}"
  puts "cycle: #{[1, 2].cycle.first(5)}"
  puts "with_index(1): #{days.each.with_index(1).map { |d, i| "#{i}-#{d}" }}"
end

main if __FILE__ == $PROGRAM_NAME
