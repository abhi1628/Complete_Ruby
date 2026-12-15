# frozen_string_literal: true

# Lesson 08.06 - Sieve of Eratosthenes, GCD/LCM, Armstrong and perfect numbers
# Python twin: 06_sieve_gcd_and_more.py

def sieve(limit)
  return [] if limit < 2

  is_prime = Array.new(limit + 1, true)
  is_prime[0] = is_prime[1] = false
  (2..Integer.sqrt(limit)).each do |i|
    next unless is_prime[i]

    (i * i).step(limit, i) { |j| is_prime[j] = false }
  end
  is_prime.each_index.select { |i| is_prime[i] }
end

def gcd(a, b) = b.zero? ? a.abs : gcd(b, a % b)

def armstrong?(n)
  digits = n.digits
  digits.sum { |d| d**digits.size } == n
end

# Sum divisor pairs (d, n / d) up to the square root instead of testing every number.
def divisor_sum(n)
  (1..Integer.sqrt(n)).sum do |d|
    next 0 unless (n % d).zero?

    pair = n / d
    pair == d || d == 1 ? d : d + pair
  end
end

def perfect?(n) = n > 1 && divisor_sum(n) == n

def main
  puts "sieve(60): #{sieve(60).inspect}"
  puts "gcd(84, 36) = #{gcd(84, 36)}  built-in: #{84.gcd(36)}  lcm: #{84.lcm(36)}"
  puts "Armstrong numbers < 1000: #{(1...1000).select { |n| armstrong?(n) }.inspect}"
  puts "Perfect numbers < 10000: #{(1...10_000).select { |n| perfect?(n) }.inspect}"
  puts "Binary of 42: #{42.to_s(2)}, bits set: #{42.to_s(2).count('1')}, 42.bit_length: #{42.bit_length}"
end

main if __FILE__ == $PROGRAM_NAME
