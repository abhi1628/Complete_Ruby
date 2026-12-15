# frozen_string_literal: true

# Lesson 03.02 - Single vs double quotes
# Original: quotes_difference.rb
# Python twin: 02_quotes_difference.py
#
# Fixes: the original printed '#{Mystr1}' (wrong capitalisation and a constant
# that was never used) and labelled '''...''' as a "Double quote string".
# '''...''' is a SINGLE-quoted string glued to two empty ones, so it does not
# interpolate. """...""" is double-quoted and does.

def main
  lang = 'Ruby'

  # --- 1. Single quotes: no interpolation, almost no escapes ---
  puts 'Single quote string: #{lang}' # rubocop:disable Lint/InterpolationCheck

  # --- 2. Double quotes: interpolation and escapes ---
  puts "Double quote string: #{lang}"

  # --- 3. ''' and """ behave like ' and " (they are not real triple quotes) ---
  puts '''Single quote string (three quotes): #{lang}''' # rubocop:disable all
  puts """Double quote string (three quotes): #{lang}""" # rubocop:disable all

  # --- 4. Escapes differ too ---
  puts 'tab:\t(literal)'
  puts "tab:\t(real tab)"

  # --- 5. Rule of thumb: single quotes unless you need #{} or escapes ---
  puts "Rubocop's default style follows exactly that rule."
end

main if __FILE__ == $PROGRAM_NAME
