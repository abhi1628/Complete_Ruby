# frozen_string_literal: true

# Lesson 16.03 - Directories, paths and globbing
# Python twin: 03_dirs_and_paths.py

require 'fileutils'
require 'pathname'
require 'tmpdir'

# Count files by extension under a directory.
def extension_counts(dir)
  files = Dir.glob('**/*', base: dir).reject { |f| File.directory?(File.join(dir, f)) }
  files.map { |f| File.extname(f) }.map { |e| e.empty? ? '(none)' : e }.tally.sort.to_h
end

def main
  Dir.mktmpdir do |root|
    FileUtils.mkdir_p(File.join(root, 'src', 'lib'))
    %w[src/app.rb src/lib/util.rb src/lib/util.py README.md Makefile].each do |f|
      File.write(File.join(root, f), "# #{f}\n")
    end
    puts "glob **/*.rb: #{Dir.glob('**/*.rb', base: root).sort}"
    puts "children of src: #{Dir.children(File.join(root, 'src')).sort}"
    puts "extension_counts: #{extension_counts(root)}"
    path = Pathname.new(root) / 'src' / 'lib' / 'util.rb'
    puts "basename=#{path.basename} extname=#{path.extname} parent=#{path.parent.basename} file?=#{path.file?}"
    puts "File.join => #{File.join('a', 'b', 'c.txt')}  home is absolute: #{File.absolute_path?(Dir.home)}"
    FileUtils.rm_rf(File.join(root, 'src'))
    puts "after rm_rf src: #{Dir.children(root).sort}"
  end
end

main if __FILE__ == $PROGRAM_NAME
