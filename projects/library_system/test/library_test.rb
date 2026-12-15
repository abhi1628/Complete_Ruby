# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/library'

class LibraryTest < Minitest::Test
  include LibrarySystem

  DAY = Date.new(2026, 1, 1)

  def setup
    @lib = Library.new
    @lib.add_book(isbn: 'A', title: 'Alpha', author: 'Zed', year: 1999, copies: 1)
    @lib.add_book(isbn: 'B', title: 'Beta', author: 'Amy', year: 2005, copies: 2)
    @lib.add_member(id: 1, name: 'Stu', tier: :student)
    @lib.add_member(id: 2, name: 'Pat', tier: :premium)
  end

  def test_books_sort_by_author_then_title
    assert_equal %w[Beta Alpha], @lib.sort.map(&:title)
  end

  def test_borrow_reduces_available_copies
    @lib.borrow('B', 1, on: DAY)
    assert_equal 1, @lib.available_copies('B')
  end

  def test_cannot_borrow_when_no_copies
    @lib.borrow('A', 1, on: DAY)
    assert_raises(NotAvailableError) { @lib.borrow('A', 2, on: DAY) }
  end

  def test_member_limit
    lib = Library.new
    4.times { |i| lib.add_book(isbn: i.to_s, title: "T#{i}", author: 'X', year: 2000) }
    lib.add_member(id: 9, name: 'Kid', tier: :student)
    3.times { |i| lib.borrow(i.to_s, 9, on: DAY) }
    assert_raises(LimitReachedError) { lib.borrow('3', 9, on: DAY) }
  end

  def test_fines_follow_policy_and_cap
    @lib.borrow('A', 1, on: DAY)
    assert_equal 0, @lib.return_book('A', 1, on: DAY + 14)
    @lib.borrow('A', 1, on: DAY)
    assert_equal 30, @lib.return_book('A', 1, on: DAY + 20)
    @lib.borrow('A', 1, on: DAY)
    assert_equal 200, @lib.return_book('A', 1, on: DAY + 200)
  end

  def test_custom_fine_policy
    lib = Library.new(fine_policy: ->(days) { days * 2 })
    lib.add_book(isbn: 'X', title: 'X', author: 'X', year: 2000)
    lib.add_member(id: 1, name: 'A')
    lib.borrow('X', 1, on: DAY)
    assert_equal 20, lib.return_book('X', 1, on: DAY + 24)
  end

  def test_unknown_records
    assert_raises(UnknownRecordError) { @lib.borrow('nope', 1) }
    assert_raises(UnknownRecordError) { @lib.borrow('A', 99) }
    assert_raises(UnknownRecordError) { @lib.return_book('A', 1) }
  end

  def test_search_is_case_insensitive_over_title_and_author
    assert_equal ['Beta'], @lib.search('AMY').map(&:title)
  end

  def test_report
    @lib.borrow('A', 1, on: DAY)
    report = @lib.report(DAY + 20)
    assert_equal 1, report[:on_loan]
    assert_equal 30, report[:fines_due]
    assert_equal({ '1990s' => 1, '2000s' => 1 }, report[:by_decade])
  end
end
