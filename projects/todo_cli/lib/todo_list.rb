# frozen_string_literal: true

require 'date'
require 'json'

module Todo
  class Error < StandardError; end

  PRIORITIES = %w[low normal high].freeze

  # An immutable task. `with` returns an updated copy.
  Task = Data.define(:id, :title, :priority, :due, :done, :tags) do
    def overdue?(today = Date.today) = !done && !due.nil? && due < today

    def to_json_hash = { id:, title:, priority:, due: due&.iso8601, done:, tags: }

    def self.from_json_hash(h)
      new(id: h['id'], title: h['title'], priority: h['priority'],
          due: h['due'] && Date.iso8601(h['due']), done: h['done'], tags: h['tags'] || [])
    end

    def to_s
      box = done ? '[x]' : '[ ]'
      extras = [("due #{due}" if due), (tags.map { |t| "##{t}" }.join(' ') unless tags.empty?)].compact
      format('%<id>3d %<box>s %<pri>-6s %<title>s%<extra>s',
             id:, box:, pri: priority, title:, extra: extras.empty? ? '' : "  (#{extras.join(', ')})")
    end
  end

  # A list of tasks persisted as JSON. Include Enumerable so callers get
  # select, sort_by, count, group_by ... for free.
  class TodoList
    include Enumerable

    def initialize(path)
      @path = path
      @tasks = File.exist?(path) ? JSON.parse(File.read(path)).map { |h| Task.from_json_hash(h) } : []
    end

    def each(&) = @tasks.each(&)

    def add(title, priority: 'normal', due: nil, tags: [])
      raise Error, 'title cannot be empty' if title.to_s.strip.empty?
      raise Error, "priority must be one of #{PRIORITIES.join(', ')}" unless PRIORITIES.include?(priority)

      due = parse_due(due)
      task = Task.new(id: next_id, title: title.strip, priority:, due:, done: false, tags: tags.map(&:downcase))
      @tasks << task
      save
      task
    end

    def complete(id) = update(id) { |t| t.with(done: true) }

    def remove(id)
      task = find_task(id)
      @tasks.delete(task)
      save
      task
    end

    def pending = reject(&:done)

    def overdue(today = Date.today) = select { |t| t.overdue?(today) }

    def tagged(tag) = select { |t| t.tags.include?(tag.downcase) }

    # Pending tasks, most urgent first: high priority, then earliest due date.
    def agenda
      pending.sort_by { |t| [-PRIORITIES.index(t.priority), t.due || Date.new(9999), t.id] }
    end

    def stats(today = Date.today)
      { total: count, done: count(&:done), pending: pending.size, overdue: overdue(today).size,
        by_priority: PRIORITIES.to_h { |p| [p, count { |t| t.priority == p }] } }
    end

    private

    def next_id = (map(&:id).max || 0) + 1

    def find_task(id) = find { |t| t.id == id } || raise(Error, "no task with id #{id}")

    def update(id)
      task = find_task(id)
      updated = yield task
      @tasks[@tasks.index(task)] = updated
      save
      updated
    end

    def parse_due(value)
      case value
      when nil, Date then value
      when 'today' then Date.today
      when 'tomorrow' then Date.today + 1
      when /\A\+(\d+)d\z/ then Date.today + Regexp.last_match(1).to_i
      else Date.iso8601(value.to_s)
      end
    rescue Date::Error
      raise Error, "cannot understand due date #{value.inspect} (use YYYY-MM-DD, today, tomorrow or +3d)"
    end

    def save = File.write(@path, JSON.pretty_generate(@tasks.map(&:to_json_hash)))
  end
end
