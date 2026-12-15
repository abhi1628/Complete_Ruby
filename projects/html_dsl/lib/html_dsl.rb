# frozen_string_literal: true

# A tiny HTML builder DSL: instance_eval + define_method + method_missing.
#
#   HtmlDsl.build do
#     ul(class: 'langs') { %w[Ruby Python].each { |l| li l } }
#   end
#
# The Python twin (html_dsl.py) uses `with` blocks instead, and the test suite
# checks that both render the demo page byte for byte the same.
module HtmlDsl
  VOID_TAGS = %w[br hr img input meta link].freeze
  TAGS = (%w[html head title style body header main footer section article nav div span p a
             h1 h2 h3 ul ol li table thead tbody tr th td strong em code pre small] + VOID_TAGS).freeze
  ESCAPES = { '&' => '&amp;', '<' => '&lt;', '>' => '&gt;', '"' => '&quot;', "'" => '&#x27;' }.freeze

  def self.escape(value) = value.to_s.gsub(/[&<>"']/, ESCAPES)

  def self.build(&) = Builder.new.render(&)

  class Builder
    INDENT = '  '

    def initialize
      @lines = []
      @depth = 0
    end

    def render(&)
      instance_eval(&)
      "#{@lines.join("\n")}\n"
    end

    # One method per known tag, generated at load time.
    TAGS.each do |name|
      define_method(name) { |content = nil, **attrs, &block| element(name, content, attrs, &block) }
    end

    def text(value) = emit(HtmlDsl.escape(value))

    def raw(html) = emit(html)

    def doctype = emit('<!DOCTYPE html>')

    # Custom elements: my_widget(...) renders <my-widget>. Only names with an
    # underscore are accepted, so a typo like `dvi` still raises NoMethodError.
    def method_missing(name, content = nil, **attrs, &)
      return super unless name.to_s.include?('_')

      element(name.to_s.delete_suffix('_').tr('_', '-'), content, attrs, &)
    end

    def respond_to_missing?(name, include_private = false) = name.to_s.include?('_') || super

    private

    def element(name, content, attrs, &block)
      open_tag = "<#{name}#{attributes(attrs)}>"
      if VOID_TAGS.include?(name)
        emit(open_tag)
      elsif block
        emit(open_tag)
        @depth += 1
        block.call
        @depth -= 1
        emit("</#{name}>")
      else
        emit("#{open_tag}#{HtmlDsl.escape(content)}</#{name}>")
      end
    end

    def attributes(attrs)
      attrs.filter_map do |key, value|
        name = key.to_s.delete_suffix('_').tr('_', '-')
        next if value.nil? || value == false

        value == true ? " #{name}" : %( #{name}="#{HtmlDsl.escape(value)}")
      end.join
    end

    def emit(line) = @lines << ((INDENT * @depth) + line)
  end
end
