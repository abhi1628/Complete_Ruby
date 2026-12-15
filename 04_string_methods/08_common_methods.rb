# frozen_string_literal: true

# Lesson 04.08 - Everyday string methods
# Python twin: 08_common_methods.py

# Turn "Hello, Ruby World!" into "hello-ruby-world".
def slugify(text) = text.downcase.gsub(/[^a-z0-9]+/, '-').delete_prefix('-').delete_suffix('-')

def palindrome?(text)
  clean = text.downcase.gsub(/[^a-z0-9]/, '')
  clean == clean.reverse
end

def main
  s = '  Ruby is Fun  '
  # --- 1. Case ---
  puts [s.upcase, s.downcase, s.swapcase, 'ruby'.capitalize].inspect
  # --- 2. Whitespace ---
  puts [s.strip, s.lstrip, s.rstrip].inspect
  # --- 3. Split and join ---
  puts 'a,b,,c'.split(',').inspect
  puts 'one two  three'.split.inspect
  # --- 4. Replace ---
  puts 'cat hat bat'.sub('at', 'og') + ' | ' + 'cat hat bat'.gsub('at', 'og')
  puts 'hello'.tr('el', 'ip')
  puts '2026-12-15'.gsub(/(\d+)-(\d+)-(\d+)/, '\3/\2/\1')
  # --- 5. Questions ---
  puts "'abc'.include?('b')=#{'abc'.include?('b')}  ''.empty?=#{''.empty?}"
  puts "'Abc'.match?(/^[A-Z]/)=#{'Abc'.match?(/^[A-Z]/)}"
  # --- 6. Helpers built from those ---
  puts slugify('Hello, Ruby World!')
  puts "palindrome?('A man, a plan, a canal: Panama') => #{palindrome?('A man, a plan, a canal: Panama')}"
  # --- 7. Iterate ---
  puts 'abc'.chars.inspect, 'abc'.each_char.map(&:ord).inspect, "l1\nl2".lines.inspect
end

main if __FILE__ == $PROGRAM_NAME
