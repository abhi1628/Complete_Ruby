# frozen_string_literal: true

# Lesson 19.02 - Modern syntax from Ruby 3.0-3.3
# Python twin: 02_modern_syntax.py

# Endless method definition (3.0)
def area(width, height) = width * height

# Argument forwarding: (...) since 2.7, and anonymous *, **, & since 3.1/3.2
def logged(...) = forward_target(...)

def logged_anonymous(*, **, &) = forward_target(*, **, &) # rubocop:disable Style/ArgumentsForwarding

def forward_target(*args, **opts, &block) = "args=#{args} opts=#{opts} block=#{block ? block.call : 'none'}"

def main
  # Hash shorthand (3.1): { x:, y: } means { x: x, y: y }
  x = 1
  y = 2
  point = { x:, y: }
  puts "hash shorthand: #{point}"
  puts "endless method: #{area(3, 4)}"
  puts "forwarding: #{logged(1, 2, mode: :fast) { 'blk' }}"
  puts "anonymous forwarding: #{logged_anonymous(3) { 'blk' }}"
  # Numbered block parameters (2.7)
  puts "numbered params: #{[1, 2, 3].map { _1 * 10 }}"
  # Beginless / endless ranges (2.6, 2.7)
  grade = ->(s) { case s when ..59 then 'F' when 60..79 then 'B' when 80.. then 'A' end }
  puts "ranges: #{[45, 70, 99].map(&grade)}"
  # Data (3.2) - see 13_classes_and_objects/04_struct_and_data.rb
  # Hash#except (3.0), Array#intersect? (3.1), Enumerable#each_cons/compact (3.1)
  puts "except: #{{ a: 1, b: 2, c: 3 }.except(:b)}  intersect?: #{[1, 2].intersect?([2, 9])}"
  # Set is autoloaded since 3.2 (and a core class in 4.0)
  puts "Set: #{Set[3, 1, 3].to_a}"
end

main if __FILE__ == $PROGRAM_NAME
