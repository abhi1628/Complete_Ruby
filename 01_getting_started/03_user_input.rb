# frozen_string_literal: true

# Lesson 01.03 - Reading user input
# Original: user_defined_inputs.rb
# Python twin: 03_user_input.py
# Run: ruby 01_getting_started/03_user_input.rb            (interactive)
#      echo -e "42\nRuby" | ruby 01_getting_started/03_user_input.rb
#
# The original printed the raw result of gets, which still had the trailing
# newline. gets returns nil at end of input, so we fall back to a default.

# Ask a question and return the answer without its newline (or the default).
def ask(question, default)
  print "#{question} "
  answer = $stdin.gets
  puts if answer.nil? # keep the output tidy when stdin is empty
  answer = answer&.chomp
  answer.nil? || answer.empty? ? default : answer
end

def main
  # --- 1. gets reads one line, chomp removes the "\n" ---
  num = ask('Enter a number:', '7')
  puts "The number entered is: #{num}"

  # --- 2. Input is always a String; convert it yourself ---
  puts "#{num} + 1 = #{Integer(num, exception: false).to_i + 1}"

  # --- 3. Text input ---
  text = ask('Enter a string:', 'Ruby')
  puts "The string entered is: #{text} (#{text.length} characters)"

  # --- 4. ARGV holds command-line arguments (like sys.argv[1:] in Python) ---
  puts "Command-line arguments: #{ARGV.inspect}"
end

main if __FILE__ == $PROGRAM_NAME
