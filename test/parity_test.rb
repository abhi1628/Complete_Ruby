# frozen_string_literal: true

require_relative 'test_helper'

# Ruby side of the parity check: every case in parity_cases.json is also
# checked against the Python twin by test/test_python_side.py, so both
# languages must agree on the same expected answer.
class ParityTest < Minitest::Test
  include RepoHelper

  CASES = JSON.parse(File.read(File.join(__dir__, 'parity_cases.json')))

  CASES.each_with_index do |c, i|
    define_method("test_#{i.to_s.rjust(2, '0')}_#{c['file'].split('/').last}_#{c['ruby'].delete('?')}") do
      lesson = load_lesson(c['file'])
      result = lesson.public_send(c['ruby'], *c['args'])
      result = result.transform_keys(&:to_s) if result.is_a?(Hash)
      if c['expected'].nil?
        assert_nil result
      else
        assert_equal c['expected'], result
      end
    end
  end

  def test_text_analyzer_reports_match_between_languages
    skip 'python3 not found' unless python
    script = File.join(ROOT, 'projects/text_analyzer/analyze')
    ruby_json = JSON.parse(capture(ruby, "#{script}.rb", '--json'))
    python_json = JSON.parse(capture(python, "#{script}.py", '--json'))
    assert_equal python_json, ruby_json
  end

  def test_html_dsl_pages_match_byte_for_byte
    skip 'python3 not found' unless python
    demo = File.join(ROOT, 'projects/html_dsl/demo')
    assert_equal capture(python, "#{demo}.py"), capture(ruby, "#{demo}.rb")
  end

  private

  def python = @python ||= %w[python3 python].find { |cmd| system(cmd, '--version', out: File::NULL, err: File::NULL) }

  def capture(*cmd)
    out, err, status = Open3.capture3(*cmd)
    assert status.success?, err
    out
  end
end
