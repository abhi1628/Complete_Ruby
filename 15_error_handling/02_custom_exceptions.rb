# frozen_string_literal: true

# Lesson 15.02 - Custom exception classes
# Python twin: 02_custom_exceptions.py

class ShopError < StandardError; end # inherit from StandardError, not Exception

class OutOfStockError < ShopError
  attr_reader :item

  def initialize(item)
    @item = item
    super("#{item} is out of stock")
  end
end

class PaymentError < ShopError; end

STOCK = { 'pen' => 3, 'book' => 0 }.freeze

def buy(item, wallet, price)
  raise OutOfStockError, item if STOCK.fetch(item, 0).zero?
  raise PaymentError, "need #{price}, have #{wallet}" if wallet < price

  "bought #{item}"
end

def main
  [['pen', 50, 10], ['book', 50, 10], ['pen', 5, 10]].each do |item, wallet, price|
    puts buy(item, wallet, price)
  rescue OutOfStockError => e
    puts "Sorry: #{e.message} (item=#{e.item})"
  rescue ShopError => e # catches any remaining shop error
    puts "#{e.class}: #{e.message}"
  end
  # Re-raise with a cause
  begin
    begin
      Integer('x')
    rescue ArgumentError
      raise ShopError, 'bad quantity'
    end
  rescue ShopError => e
    puts "#{e.message}, caused by #{e.cause.class}"
  end
end

main if __FILE__ == $PROGRAM_NAME
