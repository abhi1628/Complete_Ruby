# frozen_string_literal: true

require 'rake/testtask'

desc 'Run the Ruby test suite (lessons, parity cases and projects)'
Rake::TestTask.new(:test) do |t|
  t.libs << 'test'
  t.test_files = FileList['test/*_test.rb', 'projects/*/test/*_test.rb']
  t.warning = true
end

desc 'Run every Ruby lesson and print its output'
task :run_all do
  Dir.glob('[0-9][0-9]_*/*.rb').each do |file|
    puts "\n===== #{file} ====="
    system(RbConfig.ruby, file, in: File::NULL) || abort("#{file} failed")
  end
end

desc 'Check style with RuboCop'
task :lint do
  sh 'rubocop'
end

task default: :test
