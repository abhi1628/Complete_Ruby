# frozen_string_literal: true

# Lesson 02.04 - nil and truthiness
# Python twin: 04_nil_and_truthiness.py
#
# In Ruby ONLY nil and false are falsy. 0, "", [] and {} are all truthy.
# This is the biggest surprise for Python programmers.

def truthy?(value)
  value ? true : false
end

def main
  # --- 1. Truth table ---
  [nil, false, true, 0, '', [], {}, 'false'].each do |v|
    puts format('%-8<v>s is %<t>s', v: v.inspect, t: truthy?(v) ? 'truthy' : 'falsy')
  end

  # --- 2. Test for "empty" explicitly ---
  puts "''.empty? => #{''.empty?}   [].empty? => #{[].empty?}   0.zero? => #{0.zero?}"

  # --- 3. nil-safe navigation &. and defaults with || ---
  name = nil
  puts "name&.upcase   => #{name&.upcase.inspect}"
  puts "name || 'anon' => #{name || 'anon'}"

  # --- 4. ||= assigns only when the variable is nil/false ---
  cache = nil
  cache ||= 'computed once'
  cache ||= 'never used'
  puts "cache => #{cache}"

  # --- 5. nil converts cleanly ---
  puts "nil.to_s => #{nil.to_s.inspect}  nil.to_a => #{nil.to_a}  nil.to_i => #{nil.to_i}"
end

main if __FILE__ == $PROGRAM_NAME
