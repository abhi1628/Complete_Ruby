# frozen_string_literal: true

# Requires: Ruby 3.4+
# Lesson 19.03 - `it`, chilled strings and other Ruby 3.4 changes
# Python twin: 03_it_block_param.py

def main
  # `it` names the single block parameter (cleaner than _1)
  puts [1, 2, 3].map { it * it }.inspect
  puts %w[apple kiwi banana].select { it.length > 4 }.inspect
  puts %w[ruby python].to_h { [it, it.length] }.inspect
  # Hash#inspect changed in 3.4: {name: "Ruby"} instead of {:name=>"Ruby"}
  puts({ name: 'Ruby', 'key' => 1 }.inspect)
  # String literals without the magic comment are "chilled": mutating them
  # warns (with -W:deprecated) and they will become frozen in a future version.
  puts "frozen_string_literal comment => 'x'.frozen? #{'x'.frozen?}"
  # Error messages now quote with 'single quotes' instead of `backticks'
  begin
    nil.upcase
  rescue NoMethodError => e
    puts e.message
  end
end

main if __FILE__ == $PROGRAM_NAME
