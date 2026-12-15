# frozen_string_literal: true

# Lesson 04.03 - Frozen (immutable) strings
# Original: immutable_str.rb
# Python twin: 03_immutable_strings.py
#
# Fix: the original crashed on purpose with FrozenError and stopped the program.
# We rescue the error so the lesson runs to the end and explains it.

def main
  # --- 1. freeze makes an object immutable ---
  str1 = +'Hello World'
  str1.freeze
  puts "#{str1} (frozen? #{str1.frozen?})"

  # --- 2. Mutating a frozen string raises FrozenError ---
  begin
    str1 << ' Hello Ruby'
  rescue FrozenError => e
    puts "FrozenError: #{e.message}"
  end

  # --- 3. Non-mutating methods still work and return NEW strings ---
  str2 = str1 + ' Hello Ruby'
  puts "#{str2} (frozen? #{str2.frozen?})"

  # --- 4. With `# frozen_string_literal: true` every literal is already frozen ---
  puts "'literal'.frozen? => #{'literal'.frozen?}"

  # --- 5. dup / +@ give a mutable copy ---
  copy = str1.dup
  copy << '!'
  puts "copy => #{copy}"

  # --- 6. Bang methods mutate; plain methods return a copy ---
  word = +'ruby'
  puts "word.upcase => #{word.upcase}, word is still #{word}"
  word.upcase!
  puts "after upcase! word is #{word}"
end

main if __FILE__ == $PROGRAM_NAME
