# frozen_string_literal: true

# Lesson 17.01 - map, select, reduce and friends
# Python twin: 01_map_select_reduce.py

ORDERS = [
  { id: 1, customer: 'asha', total: 250.0, status: :paid },
  { id: 2, customer: 'ravi', total: 90.5, status: :pending },
  { id: 3, customer: 'asha', total: 120.0, status: :paid },
  { id: 4, customer: 'meera', total: 610.0, status: :refunded },
  { id: 5, customer: 'ravi', total: 45.0, status: :paid }
].freeze

def revenue_by_customer(orders)
  orders.select { |o| o[:status] == :paid }
        .group_by { |o| o[:customer] }
        .transform_values { |os| os.sum { |o| o[:total] } }
end

def main
  puts "totals: #{ORDERS.map { |o| o[:total] }}"
  puts "paid ids: #{ORDERS.select { |o| o[:status] == :paid }.map { |o| o[:id] }}"
  puts "sum with reduce: #{ORDERS.reduce(0) { |acc, o| acc + o[:total] }}"
  puts "sum with sum:    #{ORDERS.sum { |o| o[:total] }}"
  puts "revenue by customer: #{revenue_by_customer(ORDERS)}"
  puts "biggest order: #{ORDERS.max_by { |o| o[:total] }[:id]}"
  puts "statuses: #{ORDERS.map { |o| o[:status] }.tally}"
  puts "any refunded? #{ORDERS.any? { |o| o[:status] == :refunded }}  all > 10? #{ORDERS.all? { |o| o[:total] > 10 }}"
  puts "find first pending: #{ORDERS.find { |o| o[:status] == :pending }[:id]}"
  puts "filter_map (big customer names): #{ORDERS.filter_map { |o| o[:customer] if o[:total] > 100 }.uniq}"
  puts "each_with_object: #{ORDERS.each_with_object(Hash.new(0)) { |o, h| h[o[:status]] += 1 }}"
  puts "minmax_by ids: #{ORDERS.minmax_by { |o| o[:total] }.map { |o| o[:id] }}"
end

main if __FILE__ == $PROGRAM_NAME
