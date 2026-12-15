# frozen_string_literal: true

# Lesson 03.04 - Concatenating strings
# Original: concate_strings.rb
# Python twin: 04_concatenation.py
#
# Bug fixed: the original did "Hello " << "World" and "Hello ".concat(...),
# which MUTATE a string literal. Ruby 3.4+ warns "literal string will be
# frozen in the future", and with `# frozen_string_literal: true` (used
# throughout this repo) it raises FrozenError. Mutate a copy made with +'' or .dup.

def main
  # --- 1. + creates a new string ---
  str1 = 'Hello ' + 'World'
  puts str1

  # --- 2. Adjacent literals are joined at parse time ---
  str2 = 'Hello ' 'World' # rubocop:disable Lint/ImplicitStringConcatenation
  puts str2

  # --- 3. << appends IN PLACE, so start from a mutable string (+'') ---
  str3 = +'Hello '
  str3 << 'World'
  puts str3

  # --- 4. concat also mutates and accepts several arguments ---
  str4 = 'Hello '.dup
  str4.concat('Wor', 'ld')
  puts str4

  # --- 5. Interpolation is the most idiomatic way ---
  name = 'World'
  puts "Hello #{name}"

  # --- 6. Joining many pieces ---
  puts %w[Hello World from Ruby].join(' ')

  # --- 7. Why mutation matters: << changes every reference to the same object ---
  original = +'abc'
  alias_ref = original
  alias_ref << 'def'
  puts "original is now #{original.inspect}"
end

main if __FILE__ == $PROGRAM_NAME
