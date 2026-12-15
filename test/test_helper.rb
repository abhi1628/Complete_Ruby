# frozen_string_literal: true

require 'minitest/autorun'
require 'json'
require 'open3'
require 'rbconfig'

module RepoHelper
  ROOT = File.expand_path('..', __dir__)
  TOPIC_GLOB = '[0-9][0-9]_*'

  module_function

  def ruby = RbConfig.ruby

  def lesson_files(ext) = Dir.glob(File.join(ROOT, TOPIC_GLOB, "*.#{ext}"))

  def topic_dirs = Dir.glob(File.join(ROOT, TOPIC_GLOB)).select { |d| File.directory?(d) }

  def project_entry_points(ext)
    Dir.glob(File.join(ROOT, 'projects', '*', "*.#{ext}"))
       .reject { |f| File.basename(f).match?(/\A(todo_list|library|text_analyzer|html_dsl)\.py\z/) && ext == 'py' }
  end

  def relative(path) = path.delete_prefix("#{ROOT}/")

  # "# Requires: Ruby 3.4+" in the first lines of a lesson.
  def required_version(path, language)
    File.foreach(path).first(6).join[/Requires: #{language} (\d+\.\d+)\+/o, 1]
  end

  def ruby_too_old?(path)
    needed = required_version(path, 'Ruby')
    needed && Gem::Version.new(RUBY_VERSION) < Gem::Version.new(needed)
  end

  # Load a lesson's methods into a fresh object without running its demo:
  # __FILE__ is the lesson path but $PROGRAM_NAME is the test runner.
  def load_lesson(relative_path)
    path = File.join(ROOT, "#{relative_path}.rb")
    mod = Module.new
    mod.module_eval(File.read(path, encoding: 'UTF-8'), path, 1)
    Object.new.extend(mod)
  end
end
