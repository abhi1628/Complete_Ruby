#!/usr/bin/env ruby
# frozen_string_literal: true

# Library system demo. Python twin: library.py
# Run: ruby projects/library_system/library.rb

require_relative 'lib/library'

def seed(library)
  [
    ['978-1-93778-549-9', 'Eloquent Ruby', 'Russ Olsen', 2011, 2],
    ['978-1-68050-254-0', 'Programming Ruby 3.3', 'Noel Rappin', 2024, 1],
    ['978-1-49205-635-5', 'Fluent Python', 'Luciano Ramalho', 2022, 2],
    ['978-0-13-235088-4', 'Clean Code', 'Robert C. Martin', 2008, 1],
    ['978-0-20-161622-4', 'The Pragmatic Programmer', 'Andrew Hunt', 1999, 1]
  ].each do |isbn, title, author, year, copies|
    library.add_book(isbn:, title:, author:, year:, copies:)
  end
  library.add_member(id: 1, name: 'Asha', tier: :student)
  library.add_member(id: 2, name: 'Ravi')
end

def main
  lib = LibrarySystem::Library.new
  seed(lib)
  start = Date.new(2026, 11, 1)
  puts 'Catalogue (sorted with Comparable):'
  lib.sort.each { |b| puts "  #{b}" }
  puts "\nSearch 'ruby': #{lib.search('ruby').map(&:title)}"

  lib.borrow('978-1-93778-549-9', 1, on: start)
  lib.borrow('978-1-49205-635-5', 1, on: start)
  lib.borrow('978-1-93778-549-9', 2, on: start + 3)
  lib.borrow('978-0-13-235088-4', 2, on: start + 5)
  begin
    lib.borrow('978-1-93778-549-9', 2, on: start + 6)
  rescue LibrarySystem::NotAvailableError => e
    puts "Refused: #{e.message}"
  end

  fine = lib.return_book('978-1-49205-635-5', 1, on: start + 20)
  puts "Asha returned Fluent Python 6 days late, fine Rs #{fine}"

  puts "\nReport on #{start + 30}:"
  lib.report(start + 30).each { |k, v| puts "  #{k.to_s.ljust(9)} #{v}" }
end

main if __FILE__ == $PROGRAM_NAME
