# frozen_string_literal: true

# Lesson 03.06 - Heredocs and formatted output
# Python twin: 06_heredocs_and_format.py

ROWS = [['Apple', 3, 0.5], ['Banana', 12, 0.25], ['Cherry', 100, 0.1]].freeze

# Build a fixed-width receipt using format (alias: sprintf).
def receipt(rows)
  lines = rows.map do |name, qty, price|
    format('%-8<name>s %4<qty>d x %5.2<price>f = %7.2<total>f', name: name, qty: qty, price: price, total: qty * price)
  end
  total = rows.sum { |_, qty, price| qty * price }
  lines << format('%<label>27s %7.2<total>f', label: 'TOTAL', total: total)
  lines.join("\n")
end

def main
  # --- 1. format / sprintf ---
  puts format('%05.1f|%-6s|%+d|%x|%e', 3.14159, 'ab', 5, 255, 12_345.678)

  # --- 2. String#% is a shortcut ---
  puts '%s scored %d%%' % ['Abhi', 95] # rubocop:disable Style/FormatString

  # --- 3. Padding helpers ---
  puts 'left'.ljust(10, '.') + 'right'.rjust(10, '.')
  puts 'centre'.center(20, '*')

  # --- 4. A heredoc with interpolation ---
  puts <<~REPORT
    Receipt
    -------
    #{receipt(ROWS)}
  REPORT

  # --- 5. Numbers with thousands separators ---
  puts 1_234_567.to_s.reverse.scan(/\d{1,3}/).join(',').reverse
end

main if __FILE__ == $PROGRAM_NAME
