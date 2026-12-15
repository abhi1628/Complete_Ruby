# frozen_string_literal: true

# Lesson 16.02 - JSON and YAML
# Python twin: 02_json_and_yaml.py (YAML needs the third-party PyYAML in Python, so the twin shows JSON + TOML)

require 'json'
require 'yaml'

BOOK = { 'title' => 'The Ruby Way', 'year' => 2006, 'tags' => %w[ruby classic], 'in_print' => false }.freeze

def roundtrip_json(data) = JSON.parse(JSON.generate(data))

def main
  # --- 1. Ruby -> JSON text ---
  text = JSON.generate(BOOK)
  puts text
  puts JSON.pretty_generate(BOOK)
  # --- 2. JSON text -> Ruby (string keys by default, or symbols) ---
  parsed = JSON.parse(text)
  puts "parsed['tags'] => #{parsed['tags']}"
  puts "symbolize_names: #{JSON.parse(text, symbolize_names: true)[:title]}"
  puts "roundtrip equal? #{roundtrip_json(BOOK) == BOOK}"
  # --- 3. Errors ---
  begin
    JSON.parse('{bad json}')
  rescue JSON::ParserError => e
    puts "JSON::ParserError: #{e.message.lines.first.strip[0, 50]}"
  end
  # --- 4. YAML is in the standard library (Psych) ---
  yaml = BOOK.to_yaml
  puts yaml
  puts "YAML back: #{YAML.safe_load(yaml)['year']}"
end

main if __FILE__ == $PROGRAM_NAME
