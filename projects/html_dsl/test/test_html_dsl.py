"""pytest twin of html_dsl_test.rb."""

import pytest
from html_dsl import HtmlBuilder


def build(fn) -> str:
    doc = HtmlBuilder()
    fn(doc)
    return doc.render()


def test_leaf_and_nested_elements():
    def body(doc):
        with doc.ul():
            doc.li("a")
            doc.li("b")

    assert build(body) == "<ul>\n  <li>a</li>\n  <li>b</li>\n</ul>\n"


def test_escapes_text_and_attributes():
    out = build(lambda d: d.a('<b> & "c"', href="/?q='x'"))
    assert out == '<a href="/?q=&#x27;x&#x27;">&lt;b&gt; &amp; &quot;c&quot;</a>\n'


def test_attribute_rules():
    out = build(lambda d: d.input(type="checkbox", checked=True, disabled=False, data_id=7, class_="x"))
    assert out == '<input type="checkbox" checked data-id="7" class="x">\n'


def test_custom_elements_and_typos():
    assert build(lambda d: d.my_widget("hi")) == "<my-widget>hi</my-widget>\n"
    with pytest.raises(AttributeError):
        build(lambda d: d.dvi("typo"))
