# frozen_string_literal: true

# Lesson 04.05 - Walking through a string by index
# Original: string_index.rb
# Python twin: 05_string_index.py
# Run: ruby 04_string_methods/05_string_index.rb "Hello Ruby"

# Return [index, char] pairs, ignoring spaces like the original did.
def indexed_chars(text) = text.delete(' ').each_char.with_index.map { |ch, i| [i, ch] }

def main(args = ARGV)
  text = args.fetch(0, 'Hello Ruby')

  # --- 1. The original while loop ---
  chars = text.delete(' ')
  index = 0
  while index < chars.length
    puts "#{index} ---> #{chars[index]}"
    index += 1
  end

  # --- 2. The idiomatic way: each_char.with_index ---
  puts indexed_chars(text).map { |i, ch| "#{i}:#{ch}" }.join(' ')

  # --- 3. Negative indexes count from the end ---
  puts "text[0]=#{text[0]}  text[-1]=#{text[-1]}  text[100]=#{text[100].inspect} (nil, no error)"

  # --- 4. Finding characters ---
  puts "index('l')=#{text.index('l')}  rindex('l')=#{text.rindex('l').inspect}"
end

main if __FILE__ == $PROGRAM_NAME
