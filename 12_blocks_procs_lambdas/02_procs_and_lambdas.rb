# frozen_string_literal: true

# Lesson 12.02 - Procs and lambdas
# Python twin: 02_procs_and_lambdas.py

def compose_all(*fns) = fns.reduce(:>>)

def return_from_proc
  p = proc { return :from_proc } # return exits the ENCLOSING method
  p.call
  :after_proc
end

def return_from_lambda
  l = -> { return :from_lambda } # return exits only the lambda
  l.call
  :after_lambda
end

def main
  # --- 1. Creating them ---
  square = ->(x) { x * x }
  add = lambda { |a, b| a + b }
  shout = proc { |s| "#{s.upcase}!" }
  puts square.call(4), square.(5), square[6], add.call(2, 3), shout.call('hi')
  # --- 2. Arity: lambdas are strict, procs are relaxed ---
  puts "proc ignores extra args: #{shout.call('x', 'extra')}"
  begin
    square.call(1, 2)
  rescue ArgumentError => e
    puts "lambda is strict: #{e.message}"
  end
  # --- 3. return behaves differently ---
  puts "return_from_proc => #{return_from_proc}, return_from_lambda => #{return_from_lambda}"
  # --- 4. Composition and currying ---
  inc = ->(x) { x + 1 }
  double = ->(x) { x * 2 }
  puts "(inc >> double).call(3)=#{(inc >> double).call(3)} (inc << double).call(3)=#{(inc << double).call(3)}"
  puts "compose_all=#{compose_all(inc, double, square).call(1)}"
  add3 = ->(a, b, c) { a + b + c }.curry
  puts "curried: #{add3[1][2][3]}"
  # --- 5. Symbol#to_proc powers &:method ---
  puts %w[a b].map(&:upcase).inspect
  puts [1, 2, 3].map(&square).inspect
end

main if __FILE__ == $PROGRAM_NAME
