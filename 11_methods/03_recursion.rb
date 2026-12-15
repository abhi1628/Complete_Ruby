# frozen_string_literal: true

# Lesson 11.03 - Recursion
# Python twin: 03_recursion.py

def power(base, exp) = exp.zero? ? 1 : base * power(base, exp - 1)

def flatten_deep(items) = items.flat_map { |x| x.is_a?(Array) ? flatten_deep(x) : [x] }

def permutations(items)
  return [items] if items.size <= 1

  items.flat_map { |x| permutations(items - [x]).map { |rest| [x, *rest] } }
end

def binary_search(sorted, target, low = 0, high = sorted.size - 1)
  return nil if low > high

  mid = (low + high) / 2
  case sorted[mid] <=> target
  when 0 then mid
  when 1 then binary_search(sorted, target, low, mid - 1)
  else binary_search(sorted, target, mid + 1, high)
  end
end

def hanoi(n, from = 'A', to = 'C', via = 'B', moves = [])
  return moves if n.zero?

  hanoi(n - 1, from, via, to, moves)
  moves << "#{from}->#{to}"
  hanoi(n - 1, via, to, from, moves)
end

def main
  puts "power(2, 10)=#{power(2, 10)}"
  puts "flatten_deep=#{flatten_deep([1, [2, [3, [4]]]])}"
  puts "permutations(abc)=#{permutations(%w[a b c]).map(&:join)}"
  puts "binary_search=#{binary_search([1, 3, 5, 7, 9, 11], 7)}"
  puts "hanoi(3)=#{hanoi(3).join(' ')}"
  begin
    deep = ->(n) { deep.call(n + 1) }
    deep.call(0)
  rescue SystemStackError
    puts 'SystemStackError: Ruby, like Python, has no tail-call optimisation by default'
  end
end

main if __FILE__ == $PROGRAM_NAME
