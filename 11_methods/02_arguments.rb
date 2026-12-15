# frozen_string_literal: true

# Lesson 11.02 - Default, keyword, splat and block arguments
# Python twin: 02_arguments.py

def greet(name, greeting = 'Hello') = "#{greeting}, #{name}!"

# Keyword arguments; currency: is required because it has no default
def price_tag(amount, currency:, decimals: 2) = "#{currency} #{format("%.#{decimals}f", amount)}"

# *rest collects extra positional args into an array
def average(*numbers) = numbers.empty? ? 0 : numbers.sum.fdiv(numbers.size)

# **options collects extra keyword args into a hash
def build_tag(name, **attrs)
  attr_text = attrs.map { |k, v| %( #{k}="#{v}") }.join
  "<#{name}#{attr_text}>"
end

# &block captures the block as a Proc
def repeat(times, &block) = Array.new(times) { |i| block.call(i) }

def main
  puts greet('Ruby'), greet('Python', 'Hi')
  puts price_tag(9.5, currency: 'INR'), price_tag(3, currency: 'USD', decimals: 0)
  begin
    price_tag(1) # missing keyword
  rescue ArgumentError => e
    puts "ArgumentError: #{e.message}"
  end
  puts "average(1, 2, 3, 4)=#{average(1, 2, 3, 4)} average()=#{average}"
  puts "splat an array into args: #{average(10, 20)}"
  puts build_tag('a', href: '/home', class: 'nav')
  opts = { id: 'main' }
  puts build_tag('div', **opts)
  puts repeat(3) { |i| "item #{i}" }.inspect
end

main if __FILE__ == $PROGRAM_NAME
