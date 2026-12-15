#!/usr/bin/env ruby
# frozen_string_literal: true

# Todo CLI - a showcase of OptionParser, Data, Enumerable, JSON and custom errors.
# Python twin: todo.py
#
#   ruby projects/todo_cli/todo.rb add "Write README" --priority high --due +2d --tag docs
#   ruby projects/todo_cli/todo.rb list [--all] [--tag docs]
#   ruby projects/todo_cli/todo.rb done 1
#   ruby projects/todo_cli/todo.rb rm 1
#   ruby projects/todo_cli/todo.rb stats
#   ruby projects/todo_cli/todo.rb demo          (runs every command on a throwaway file)
#
# Tasks are stored in ./todo.json, or in the file named by --file or $TODO_FILE.

require 'optparse'
require 'tmpdir'
require_relative 'lib/todo_list'

module Todo
  class CLI
    def initialize(out = $stdout) = @out = out

    def run(argv)
      options = { file: ENV.fetch('TODO_FILE', 'todo.json'), priority: 'normal', tags: [], all: false }
      parser = build_parser(options)
      args = parser.parse(argv)
      command = args.shift || 'help'
      return @out.puts(parser) if command == 'help'
      return demo if command == 'demo'

      dispatch(command, args, options)
      0
    rescue Todo::Error, OptionParser::ParseError => e
      @out.puts "error: #{e.message}"
      1
    end

    private

    def dispatch(command, args, options)
      list = TodoList.new(options[:file])
      case command
      when 'add'
        task = list.add(args.join(' '), priority: options[:priority], due: options[:due], tags: options[:tags])
        @out.puts "added: #{task}"
      when 'list'
        tasks = options[:all] ? list.sort_by(&:id) : list.agenda
        tasks = tasks.select { |t| t.tags.include?(options[:tag]) } if options[:tag]
        @out.puts(tasks.empty? ? 'nothing to do' : tasks)
      when 'done' then @out.puts "completed: #{list.complete(Integer(args.first))}"
      when 'rm' then @out.puts "removed: #{list.remove(Integer(args.first))}"
      when 'stats' then list.stats.each { |k, v| @out.puts "#{k.to_s.ljust(12)} #{v}" }
      else raise Todo::Error, "unknown command #{command.inspect} (try help)"
      end
    rescue ArgumentError, TypeError
      raise Todo::Error, 'please give a numeric task id'
    end

    def build_parser(options)
      OptionParser.new do |o|
        o.banner = 'Usage: todo.rb COMMAND [options]   commands: add list done rm stats demo help'
        o.on('-f', '--file PATH', 'JSON file to use') { |v| options[:file] = v }
        o.on('-p', '--priority LEVEL', PRIORITIES, 'low | normal | high (default normal)') do |v|
          options[:priority] = v
        end
        o.on('-d', '--due DATE', 'YYYY-MM-DD, today, tomorrow or +Nd') { |v| options[:due] = v }
        o.on('-t', '--tag TAG', 'tag a task (repeatable) or filter list') do |v|
          options[:tags] << v
          options[:tag] = v.downcase
        end
        o.on('-a', '--all', 'list done tasks too') { options[:all] = true }
      end
    end

    def demo
      Dir.mktmpdir do |dir|
        file = File.join(dir, 'demo.json')
        [
          %w[add Buy milk --due today --tag home],
          ['add', 'Write the README', '-p', 'high', '--due', '+2d', '-t', 'docs'],
          ['add', 'Learn pattern matching', '-p', 'low', '-t', 'ruby'],
          %w[done 1], %w[list], %w[list --all], %w[stats], %w[rm 99]
        ].each do |argv|
          @out.puts "$ todo #{argv.join(' ')}"
          run(argv + ['--file', file])
        end
      end
      0
    end
  end
end

exit(Todo::CLI.new.run(ARGV.empty? ? ['demo'] : ARGV)) if __FILE__ == $PROGRAM_NAME
