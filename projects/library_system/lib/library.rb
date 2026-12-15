# frozen_string_literal: true

require 'date'

# A small library domain model: classes, Comparable, Enumerable, custom errors,
# Struct/Data value objects and a fine policy injected as a lambda.
module LibrarySystem
  class Error < StandardError; end
  class NotAvailableError < Error; end
  class LimitReachedError < Error; end
  class UnknownRecordError < Error; end

  class Book
    include Comparable

    attr_reader :isbn, :title, :author, :year, :copies

    def initialize(isbn:, title:, author:, year:, copies: 1)
      @isbn = isbn
      @title = title
      @author = author
      @year = year
      @copies = copies
    end

    def <=>(other) = [author, title] <=> [other.author, other.title]

    def to_s = "#{title} by #{author} (#{year})"
  end

  MEMBER_LIMITS = { student: 3, standard: 5, premium: 10 }.freeze

  Member = Data.define(:id, :name, :tier) do
    def limit = MEMBER_LIMITS.fetch(tier)
  end

  Loan = Struct.new(:book, :member, :borrowed_on, :due_on, :returned_on, keyword_init: true) do
    def open? = returned_on.nil?

    def days_late(today = Date.today) = [((returned_on || today) - due_on).to_i, 0].max
  end

  # Default fine: Rs 5 a day, capped at Rs 200 per loan.
  DEFAULT_FINE_POLICY = ->(days_late) { [days_late * 5, 200].min }

  class Library
    include Enumerable

    LOAN_DAYS = 14

    attr_reader :loans

    def initialize(fine_policy: DEFAULT_FINE_POLICY)
      @books = {}
      @members = {}
      @loans = []
      @fine_policy = fine_policy
    end

    def each(&) = @books.each_value(&)

    def add_book(**attrs)
      book = Book.new(**attrs)
      @books[book.isbn] = book
    end

    def add_member(id:, name:, tier: :standard) = @members[id] = Member.new(id:, name:, tier:)

    def available_copies(isbn) = book(isbn).copies - open_loans.count { |l| l.book.isbn == isbn }

    def borrow(isbn, member_id, on: Date.today)
      bk = book(isbn)
      mem = member(member_id)
      raise NotAvailableError, "no copies of '#{bk.title}' left" unless available_copies(isbn).positive?
      raise LimitReachedError, "#{mem.name} already has #{mem.limit} books" if open_loans_for(mem).size >= mem.limit

      Loan.new(book: bk, member: mem, borrowed_on: on, due_on: on + LOAN_DAYS).tap { |loan| @loans << loan }
    end

    # Returns the fine charged for this loan.
    def return_book(isbn, member_id, on: Date.today)
      loan = open_loans.find { |l| l.book.isbn == isbn && l.member.id == member_id } ||
             raise(UnknownRecordError, "member #{member_id} has not borrowed #{isbn}")
      loan.returned_on = on
      @fine_policy.call(loan.days_late)
    end

    def search(text)
      pattern = /#{Regexp.escape(text)}/i
      select { |b| b.title.match?(pattern) || b.author.match?(pattern) }.sort
    end

    def overdue(today = Date.today) = open_loans.select { |l| l.days_late(today).positive? }

    def report(today = Date.today)
      {
        books: count,
        copies: sum(&:copies),
        on_loan: open_loans.size,
        overdue: overdue(today).map { |l| "#{l.member.name}: #{l.book.title} (#{l.days_late(today)} days)" },
        fines_due: overdue(today).sum { |l| @fine_policy.call(l.days_late(today)) },
        popular: @loans.map { |l| l.book.title }.tally.sort_by { |title, n| [-n, title] }.first(3).map(&:first),
        by_decade: group_by { |b| "#{b.year / 10 * 10}s" }.transform_values(&:size).sort.to_h
      }
    end

    private

    def book(isbn) = @books.fetch(isbn) { raise UnknownRecordError, "unknown ISBN #{isbn}" }

    def member(id) = @members.fetch(id) { raise UnknownRecordError, "unknown member #{id}" }

    def open_loans = @loans.select(&:open?)

    def open_loans_for(mem) = open_loans.select { |l| l.member == mem }
  end
end
