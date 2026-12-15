# frozen_string_literal: true

# Lesson 13.01 - Classes, attributes and instances
# Python twin: 01_classes.py

class BankAccount
  attr_reader :owner, :balance # getters
  attr_accessor :nickname      # getter + setter

  @@accounts_opened = 0 # class variable, shown for comparison (prefer class instance variables)

  def initialize(owner, balance = 0)
    @owner = owner
    @balance = balance
    @@accounts_opened += 1
  end

  def deposit(amount)
    raise ArgumentError, 'amount must be positive' unless amount.positive?

    @balance += amount
    self # returning self allows chaining
  end

  def withdraw(amount)
    raise ArgumentError, 'insufficient funds' if amount > @balance

    @balance -= amount
    self
  end

  def self.accounts_opened = @@accounts_opened

  def to_s = "#{owner}: #{format('%.2f', balance)}"

  def inspect = "#<BankAccount owner=#{owner.inspect} balance=#{balance}>"
end

def main
  acct = BankAccount.new('Abhi', 100)
  acct.deposit(50).withdraw(30)
  acct.nickname = 'savings'
  puts acct, acct.inspect, "nickname=#{acct.nickname}"
  begin
    acct.withdraw(1_000)
  rescue ArgumentError => e
    puts "Error: #{e.message}"
  end
  begin
    acct.balance = 5
  rescue NoMethodError
    puts 'balance has no setter (attr_reader only)'
  end
  BankAccount.new('Guido')
  puts "accounts opened: #{BankAccount.accounts_opened}"
  puts "instance_variables: #{acct.instance_variables.inspect}"
end

main if __FILE__ == $PROGRAM_NAME
