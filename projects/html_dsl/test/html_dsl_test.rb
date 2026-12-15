# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/html_dsl'

class HtmlDslTest < Minitest::Test
  def test_leaf_and_nested_elements
    html = HtmlDsl.build { ul { li 'a'; li 'b' } } # rubocop:disable Style/Semicolon
    assert_equal "<ul>\n  <li>a</li>\n  <li>b</li>\n</ul>\n", html
  end

  def test_escapes_text_and_attributes
    html = HtmlDsl.build { a '<b> & "c"', href: "/?q='x'" }
    assert_equal %(<a href="/?q=&#x27;x&#x27;">&lt;b&gt; &amp; &quot;c&quot;</a>\n), html
  end

  def test_attribute_rules
    html = HtmlDsl.build { input(type: 'checkbox', checked: true, disabled: false, data_id: 7, class_: 'x') }
    assert_equal %(<input type="checkbox" checked data-id="7" class="x">\n), html
  end

  def test_custom_elements_and_typos
    assert_equal("<my-widget>hi</my-widget>\n", HtmlDsl.build { my_widget 'hi' })
    assert_raises(NameError) { HtmlDsl.build { dvi 'typo' } }
  end

  def test_p_means_paragraph_inside_the_builder
    assert_equal("<p>text</p>\n", HtmlDsl.build { p 'text' })
  end

  def test_block_can_use_outer_variables
    items = %w[x y]
    html = HtmlDsl.build { ol { items.each { |i| li i } } }
    assert_includes html, '<li>y</li>'
  end
end
