# frozen_string_literal: true

# Lesson 04.07 - Counting vowels
# Original: count_vowels.rb
# Python twin: 07_count_vowels.py
# Run: ruby 04_string_methods/07_count_vowels.rb "Programming in Ruby"
#
# Cleanup: the original method printed with p instead of returning a value,
# so it could not be reused or tested. Now it returns the count.

def count_vowels(text) = text.scan(/[aeiou]/i).count

# Same result with String#count, which takes a character set.
def count_vowels_fast(text) = text.downcase.count('aeiou')

def vowel_frequency(text) = text.downcase.scan(/[aeiou]/).tally.sort.to_h

def main(args = ARGV)
  text = args.fetch(0, 'Programming in Ruby is AWESOME')
  puts "Text: #{text}"
  puts "Vowels (scan):  #{count_vowels(text)}"
  puts "Vowels (count): #{count_vowels_fast(text)}"
  puts "Frequency: #{vowel_frequency(text)}"
  puts "Consonants: #{text.count('a-zA-Z') - count_vowels(text)}"
end

main if __FILE__ == $PROGRAM_NAME
