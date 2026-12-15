# frozen_string_literal: true

# Lesson 06.02 - Leap years in a range
# Original: check_leap_year.rb
# Python twin: 02_check_leap_year.py
# Run: ruby 06_conditionals/02_check_leap_year.rb 1896 1905
#
# Bug fixed: if the lower year was larger than the upper year the original
# printed nothing at all. We swap the bounds. The rule itself is unchanged:
# divisible by 4 and not by 100, or divisible by 400.

def leap_year?(year) = (year % 4).zero? && (year % 100 != 0 || (year % 400).zero?)

def leap_years_between(from, to)
  from, to = to, from if from > to
  (from..to).select { |y| leap_year?(y) }
end

def main(args = ARGV)
  a = Integer(args.fetch(0, '1896'))
  b = Integer(args.fetch(1, '1905'))
  ([a, b].min..[a, b].max).each do |y|
    puts "#{y} is #{leap_year?(y) ? 'a' : 'not a'} leap year"
  end
  puts "Leap years: #{leap_years_between(a, b).join(', ')}"
  # The standard library already knows the rule:
  require 'date'
  puts "Date.leap?(2000) = #{Date.leap?(2000)}, Date.leap?(1900) = #{Date.leap?(1900)}"
end

main if __FILE__ == $PROGRAM_NAME
