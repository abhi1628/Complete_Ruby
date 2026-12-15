#!/usr/bin/env ruby
# frozen_string_literal: true

# Text analyzer CLI. Python twin: analyze.py
#   ruby projects/text_analyzer/analyze.rb                 (analyses sample.txt)
#   ruby projects/text_analyzer/analyze.rb essay.txt --top 10
#   cat essay.txt | ruby projects/text_analyzer/analyze.rb - --json

require 'json'
require 'optparse'
require_relative 'lib/text_analyzer'

options = { json: false, top: 5 }
OptionParser.new do |o|
  o.banner = 'Usage: analyze.rb [FILE|-] [--json] [--top N]'
  o.on('--json', 'print machine-readable JSON') { options[:json] = true }
  o.on('--top N', Integer, 'how many top words to show') { |n| options[:top] = n }
end.parse!

source = ARGV.first || File.join(__dir__, 'sample.txt')
text = source == '-' ? $stdin.read : File.read(source, encoding: 'UTF-8')
report = TextAnalyzer.analyze(text, top_n: options[:top])
puts options[:json] ? JSON.pretty_generate(report) : TextAnalyzer.format_report(report)
