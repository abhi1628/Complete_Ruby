# frozen_string_literal: true

require_relative 'test_helper'

# Every lesson has a Python twin and a header that names it; every topic has a README.
class StructureTest < Minitest::Test
  include RepoHelper

  def test_every_ruby_lesson_has_a_python_twin
    missing = lesson_files('rb').reject { |rb| File.exist?(rb.sub(/\.rb\z/, '.py')) }
    assert_empty(missing.map { |f| relative(f) })
  end

  def test_every_python_twin_has_a_ruby_lesson
    orphans = lesson_files('py').reject { |py| File.exist?(py.sub(/\.py\z/, '.rb')) }
    assert_empty(orphans.map { |f| relative(f) })
  end

  def test_ruby_lessons_name_their_twin_in_the_header
    bad = lesson_files('rb').reject do |rb|
      File.foreach(rb).first(8).join.include?("Python twin: #{File.basename(rb, '.rb')}.py")
    end
    assert_empty(bad.map { |f| relative(f) })
  end

  def test_every_topic_and_project_has_a_readme
    dirs = topic_dirs + Dir.glob(File.join(ROOT, 'projects', '*/'))
    assert_empty(dirs.reject { |d| File.exist?(File.join(d, 'README.md')) }.map { |d| relative(d) })
  end

  def test_all_original_programs_are_mapped_in_changes
    changes = File.read(File.join(ROOT, 'CHANGES.md'))
    originals = File.read(File.join(ROOT, 'test', 'original_files.txt')).split
    assert_equal 30, originals.size
    assert_empty(originals.reject { |name| changes.include?("`#{name}`") })
  end
end
