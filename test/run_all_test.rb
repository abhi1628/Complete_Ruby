# frozen_string_literal: true

require_relative 'test_helper'

# Runs every Ruby lesson and every project entry point as its own process,
# with no arguments and empty stdin, and checks that it exits cleanly and
# prints no warnings (ruby -w).
class RunAllTest < Minitest::Test
  include RepoHelper

  (RepoHelper.lesson_files('rb') + RepoHelper.project_entry_points('rb')).each do |path|
    rel = RepoHelper.relative(path)
    define_method("test_runs_#{rel.gsub(/\W/, '_')}") do
      skip "#{rel} needs Ruby #{required_version(path, 'Ruby')}+" if ruby_too_old?(path)

      Dir.mktmpdir do |tmp|
        out, err, status = Open3.capture3(ruby, '-w', path, stdin_data: '', chdir: tmp)
        assert status.success?, "#{rel} exited with #{status.exitstatus}\n#{err}"
        # .b compares raw bytes: lessons print Unicode even when the locale is ASCII-only
        refute_match(/warning:/, err.b, "#{rel} printed warnings")
        refute_empty out.b.strip, "#{rel} printed nothing"
      end
    end
  end
end
