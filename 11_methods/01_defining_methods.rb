# frozen_string_literal: true

# Lesson 11.01 - Defining methods
# Python twin: 01_defining_methods.py

# --- 1. The last expression is returned automatically ---
def square(n)
  n * n
end

# --- 2. Endless method (Ruby 3.0+) for one-liners ---
def cube(n) = n**3

# --- 3. Predicate methods end in ? and return true/false ---
def adult?(age) = age >= 18

# --- 4. Bang methods end in ! and are the "dangerous" version ---
def shout!(text)
  text.upcase!
  text << '!'
end

# --- 5. Explicit return for early exit ---
def safe_divide(a, b)
  return nil if b.zero?

  a.fdiv(b)
end

# --- 6. Several return values come back as an array ---
def stats(numbers) = [numbers.min, numbers.max, numbers.sum]

def main
  puts "square(7)=#{square(7)} cube(3)=#{cube(3)} adult?(17)=#{adult?(17)}"
  word = +'hello'
  shout!(word)
  puts "after shout!: #{word}"
  puts "safe_divide(1, 0)=#{safe_divide(1, 0).inspect} safe_divide(7, 2)=#{safe_divide(7, 2)}"
  lo, hi, total = stats([4, 8, 1])
  puts "lo=#{lo} hi=#{hi} total=#{total}"
  # Parentheses are optional when calling
  puts square 5
  # Methods are objects too
  m = method(:square)
  puts "method(:square).arity=#{m.arity} [1, 2, 3].map(&m)=#{[1, 2, 3].map(&m)}"
end

main if __FILE__ == $PROGRAM_NAME
