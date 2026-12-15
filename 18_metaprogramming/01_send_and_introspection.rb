# frozen_string_literal: true

# Lesson 18.01 - send, respond_to? and introspection
# Python twin: 01_send_and_introspection.py

class Calculator
  def add(a, b) = a + b
  def sub(a, b) = a - b
  def mul(a, b) = a * b

  def div(a, b) = b.zero? ? Float::NAN : a.fdiv(b)
end

# Run "add 2 3"-style commands by calling methods by name.
def run_command(calc, line)
  op, *args = line.split
  return "unknown command #{op}" unless calc.respond_to?(op)

  calc.public_send(op, *args.map { |a| Integer(a) })
end

def main
  calc = Calculator.new
  ['add 2 3', 'mul 4 5', 'div 7 2', 'pow 2 8'].each { |cmd| puts "#{cmd.ljust(8)} => #{run_command(calc, cmd)}" }
  puts "public_instance_methods(false): #{Calculator.public_instance_methods(false).sort}"
  puts "instance_method(:add).arity = #{Calculator.instance_method(:add).arity}"
  puts "calc.method(:mul).owner = #{calc.method(:mul).owner}"
  puts "5.respond_to?(:+) = #{5.respond_to?(:+)},  Integer.method_defined?(:even?) = #{Integer.method_defined?(:even?)}"
  # Instance variables can be read and set by name too
  calc.instance_variable_set(:@memory, 42)
  puts "instance_variable_get(:@memory) = #{calc.instance_variable_get(:@memory)}"
end

main if __FILE__ == $PROGRAM_NAME
