# frozen_string_literal: true

# Lesson 10.03 - Default values, counting and grouping
# Python twin: 03_default_values_and_counting.py

TEXT = 'the quick brown fox jumps over the lazy dog the end'

def word_counts(text)
  counts = Hash.new(0) # missing keys read as 0
  text.split.each { |w| counts[w] += 1 }
  counts
end

def top_words(text, n) = text.split.tally.max_by(n) { |_, c| c }

def main
  # --- 1. Hash.new(0) for counters ---
  puts word_counts(TEXT).inspect
  # --- 2. tally does the same in one call ---
  puts "top 2: #{top_words(TEXT, 2).inspect}"
  # --- 3. A block default can build a new object per key ---
  groups = Hash.new { |h, k| h[k] = [] }
  TEXT.split.each { |w| groups[w.length] << w }
  puts groups.sort.to_h.inspect
  # --- 4. Trap: Hash.new([]) shares ONE array for every key ---
  shared = Hash.new([])
  shared[:a] << 1 # mutates the shared default and stores NOTHING in the hash
  puts "shared[:a]=#{shared[:a]} shared[:other]=#{shared[:other]} size=#{shared.size}"
  # --- 5. Counting characters ---
  puts 'mississippi'.chars.tally.sort_by { |ch, c| [-c, ch] }.inspect
end

main if __FILE__ == $PROGRAM_NAME
