# frozen_string_literal: true

# Lesson 06.04 - case / when
# Python twin: 04_case_when.py

def grade(score)
  case score
  when 90..100 then 'A'
  when 80...90 then 'B'
  when 70...80 then 'C'
  when 0...70 then 'F'
  else 'invalid'
  end
end

def classify(value)
  case value
  when Integer, Float then 'number'
  when /\A\d+\z/ then 'numeric string'
  when String then 'string'
  when nil then 'nothing'
  when ->(v) { v.respond_to?(:each) } then 'collection'
  else 'something else'
  end
end

def main
  # --- 1. when uses === so ranges match by inclusion ---
  [95, 85, 72, 40, 120].each { |s| puts "#{s} -> #{grade(s)}" }
  # --- 2. Classes, regexes and lambdas all work as when-conditions ---
  [42, '42', 'ruby', nil, [1, 2], :sym].each { |v| puts "#{v.inspect} -> #{classify(v)}" }
  # --- 3. case without a subject is a tidy if/elsif chain ---
  temp = 31
  feeling = case
            when temp > 30 then 'hot'
            when temp > 15 then 'pleasant'
            else 'cold'
            end
  puts "#{temp}C feels #{feeling}"
end

main if __FILE__ == $PROGRAM_NAME
