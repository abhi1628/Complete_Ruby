# frozen_string_literal: true

# Lesson 20.02 - Spec-style tests and hand-written fakes
# Python twin: 02_spec_style_and_fakes.py (unittest.mock)
# Run: ruby 20_testing/02_spec_style_and_fakes.rb
#
# Note: Minitest 6 moved mocks/stubs into the separate `minitest-mock` gem.
# A small fake object, as below, needs no extra gem and is often clearer anyway.

require 'minitest/autorun'

# --- Code under test: depends on a "clock" and a "mailer" passed in ---
class ReminderService
  def initialize(clock:, mailer:)
    @clock = clock
    @mailer = mailer
  end

  def send_due(tasks)
    due = tasks.select { |t| t[:due] <= @clock.today }
    due.each { |t| @mailer.deliver(to: t[:owner], subject: "Due: #{t[:title]}") }
    due.size
  end
end

FixedClock = Struct.new(:today)

class FakeMailer
  attr_reader :sent

  def initialize = @sent = []

  def deliver(**message) = @sent << message
end

describe ReminderService do
  before do
    @mailer = FakeMailer.new
    @service = ReminderService.new(clock: FixedClock.new(20), mailer: @mailer)
    @tasks = [
      { title: 'Pay rent', owner: 'asha', due: 15 },
      { title: 'Renew domain', owner: 'ravi', due: 20 },
      { title: 'Plan trip', owner: 'asha', due: 28 }
    ]
  end

  it 'returns how many reminders were sent' do
    _(@service.send_due(@tasks)).must_equal 2
  end

  it 'emails only the owners of due tasks' do
    @service.send_due(@tasks)
    _(@mailer.sent.map { |m| m[:to] }).must_equal %w[asha ravi]
  end

  it 'sends nothing when nothing is due' do
    _(@service.send_due([@tasks.last])).must_equal 0
    _(@mailer.sent).must_be_empty
  end
end
