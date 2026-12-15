# frozen_string_literal: true

# Lesson 18.03 - method_missing, respond_to_missing? and open classes
# Python twin: 03_method_missing.py

# A config object that answers config.db_host from a hash.
class Config
  def initialize(data) = @data = data.transform_keys(&:to_s)

  def method_missing(name, *args)
    key = name.to_s
    if key.end_with?('=')
      @data[key.chomp('=')] = args.first
    elsif @data.key?(key)
      @data[key]
    else
      super # keep the normal NoMethodError for unknown names
    end
  end

  def respond_to_missing?(name, include_private = false)
    @data.key?(name.to_s.chomp('=')) || name.to_s.end_with?('=') || super
  end
end

# Refinements: add a method to a core class without changing it globally.
module StringExtras
  refine String do
    def shout = "#{upcase}!"
  end
end

using StringExtras

def main
  cfg = Config.new(db_host: 'localhost', port: 5432)
  puts "cfg.db_host=#{cfg.db_host} cfg.port=#{cfg.port}"
  cfg.debug = true
  puts "cfg.debug=#{cfg.debug} respond_to?(:port)=#{cfg.respond_to?(:port)}"
  begin
    cfg.nope
  rescue NoMethodError => e
    puts "NoMethodError: #{e.name}"
  end
  puts 'refinement'.shout
end

main if __FILE__ == $PROGRAM_NAME
