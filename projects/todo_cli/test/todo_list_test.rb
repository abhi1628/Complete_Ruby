# frozen_string_literal: true

require 'minitest/autorun'
require 'stringio'
require 'tmpdir'
require_relative '../lib/todo_list'
require_relative '../todo'

class TodoListTest < Minitest::Test
  def setup
    @dir = Dir.mktmpdir
    @path = File.join(@dir, 'todo.json')
    @list = Todo::TodoList.new(@path)
  end

  def teardown = FileUtils.remove_entry(@dir)

  def test_add_assigns_increasing_ids_and_persists
    @list.add('one')
    @list.add('two', tags: ['Home'])
    reloaded = Todo::TodoList.new(@path)
    assert_equal [1, 2], reloaded.map(&:id)
    assert_equal ['home'], reloaded.tagged('HOME').first.tags
  end

  def test_rejects_bad_input
    assert_raises(Todo::Error) { @list.add('   ') }
    assert_raises(Todo::Error) { @list.add('x', priority: 'urgent') }
    assert_raises(Todo::Error) { @list.add('x', due: 'someday') }
    assert_raises(Todo::Error) { @list.complete(42) }
  end

  def test_complete_returns_new_immutable_task
    task = @list.add('x')
    done = @list.complete(task.id)
    assert done.done
    refute task.done, 'Data objects are immutable; the old value is unchanged'
    assert_empty @list.pending
  end

  def test_agenda_orders_by_priority_then_due_date
    @list.add('low', priority: 'low')
    @list.add('high later', priority: 'high', due: '2030-01-10')
    @list.add('high sooner', priority: 'high', due: '2030-01-02')
    assert_equal ['high sooner', 'high later', 'low'], @list.agenda.map(&:title)
  end

  def test_overdue_and_stats
    @list.add('late', due: '2020-01-01')
    @list.add('fine', due: '2099-01-01')
    today = Date.new(2026, 12, 15)
    assert_equal ['late'], @list.overdue(today).map(&:title)
    assert_equal({ total: 2, done: 0, pending: 2, overdue: 1,
                   by_priority: { 'low' => 0, 'normal' => 2, 'high' => 0 } }, @list.stats(today))
  end

  def test_relative_due_dates
    assert_equal Date.today + 3, @list.add('x', due: '+3d').due
  end

  def test_cli_add_list_and_errors
    out = StringIO.new
    cli = Todo::CLI.new(out)
    assert_equal 0, cli.run(['add', 'Ship it', '-p', 'high', '--file', @path])
    assert_equal 0, cli.run(['list', '--file', @path])
    assert_equal 1, cli.run(['done', 'abc', '--file', @path])
    assert_equal 1, cli.run(['add', 'x', '-p', 'urgent', '--file', @path])
    assert_match(/Ship it/, out.string)
    assert_match(/numeric task id/, out.string)
  end
end
