# frozen_string_literal: true

# Lesson 16.01 - Reading and writing files
# Python twin: 01_read_write_files.py
# Files are written to a temporary directory, so running this leaves no mess.

require 'tmpdir'

def line_stats(path)
  lines = File.readlines(path, chomp: true)
  { lines: lines.size, words: lines.sum { |l| l.split.size }, longest: lines.max_by(&:length) }
end

def main
  Dir.mktmpdir do |dir|
    path = File.join(dir, 'notes.txt')
    # --- 1. Write the whole file at once ---
    File.write(path, "Ruby was created by Matz.\nPython was created by Guido.\n")
    # --- 2. Append with a block: the file is closed automatically ---
    File.open(path, 'a') { |f| f.puts 'Both appeared in the 1990s.' }
    # --- 3. Read everything ---
    puts File.read(path)
    # --- 4. Line by line (memory friendly for big files) ---
    File.foreach(path).with_index(1) { |line, n| puts "#{n}: #{line.chomp}" }
    # --- 5. Info ---
    puts "size=#{File.size(path)} bytes, exist?=#{File.exist?(path)}, ext=#{File.extname(path)}"
    puts "stats=#{line_stats(path)}"
  end
end

main if __FILE__ == $PROGRAM_NAME
