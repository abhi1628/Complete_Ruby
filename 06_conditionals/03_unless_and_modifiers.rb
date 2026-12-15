# frozen_string_literal: true

# Lesson 06.03 - unless and statement modifiers
# Python twin: 03_unless_and_modifiers.py

def describe_stock(count)
  return 'out of stock' if count.zero?
  return 'invalid count' unless count.positive?

  count < 5 ? 'running low' : 'in stock'
end

def main
  logged_in = false
  # --- 1. unless = if not ---
  unless logged_in # rubocop:disable Style/IfUnlessModifier
    puts 'Please log in'
  end
  # --- 2. Modifier form for one-liners ---
  puts 'Welcome back' if logged_in
  puts 'Guest mode' unless logged_in
  # --- 3. Guard clauses with modifiers keep methods flat ---
  [0, -3, 2, 50].each { |c| puts "#{c} -> #{describe_stock(c)}" }
  # --- 4. Avoid unless ... else; flip it to if ---
  puts(logged_in ? 'dashboard' : 'login page')
end

main if __FILE__ == $PROGRAM_NAME
