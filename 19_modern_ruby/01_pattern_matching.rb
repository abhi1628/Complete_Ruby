# frozen_string_literal: true

# Lesson 19.01 - Pattern matching with case/in (Ruby 3.0+)
# Python twin: 01_pattern_matching.py

def describe(event)
  case event
  in { type: 'click', x: Integer => x, y: Integer => y } if x.negative? || y.negative?
    'click outside the window'
  in { type: 'click', x:, y: }
    "click at (#{x}, #{y})"
  in { type: 'key', key: 'q' | 'Q' }
    'quit'
  in { type: 'key', key: String => key }
    "key #{key}"
  in { type: 'scroll', delta: Float | Integer => d }
    "scroll #{d.positive? ? 'down' : 'up'}"
  in [first, *rest]
    "batch of #{rest.size + 1} events starting with #{describe(first)}"
  in nil
    'no event'
  else
    "unknown: #{event.inspect}"
  end
end

def main
  events = [
    { type: 'click', x: 10, y: 20 },
    { type: 'click', x: -1, y: 5 },
    { type: 'key', key: 'Q' },
    { type: 'key', key: 'a' },
    { type: 'scroll', delta: -3 },
    [{ type: 'key', key: 'x' }, { type: 'key', key: 'y' }],
    nil,
    { type: 'resize' }
  ]
  events.each { |e| puts describe(e) }
  # Rightward assignment and the boolean `in` check
  config = { db: { user: 'admin', port: 5432 } }
  config => { db: { port: } }
  puts "port extracted with =>: #{port}"
  puts "config in { db: { user: String } } => #{config in { db: { user: String } }}"
  # Find pattern (Ruby 3.0+)
  case [1, 42, 'x', :done, 7]
  in [*, String => s, Symbol => sym, *]
    puts "found #{s.inspect} followed by #{sym.inspect}"
  end
end

main if __FILE__ == $PROGRAM_NAME
