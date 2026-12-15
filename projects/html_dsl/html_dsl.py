"""A tiny HTML builder - Python twin of lib/html_dsl.rb.

Ruby nests markup with blocks + instance_eval; Python nests it with `with` blocks:

    doc = HtmlBuilder()
    with doc.ul(class_="langs"):
        for lang in ["Ruby", "Python"]:
            doc.li(lang)
    print(doc.render())
"""

from __future__ import annotations

import html
from collections.abc import Iterator
from contextlib import contextmanager

VOID_TAGS = ("br", "hr", "img", "input", "meta", "link")
TAGS = frozenset(
    "html head title style body header main footer section article nav div span p a "
    "h1 h2 h3 ul ol li table thead tbody tr th td strong em code pre small".split()
) | frozenset(VOID_TAGS)
INDENT = "  "


def escape(value: object) -> str:
    return html.escape(str(value), quote=True)  # same five characters as the Ruby ESCAPES table


class HtmlBuilder:
    def __init__(self) -> None:
        self._lines: list[str] = []
        self._depth = 0

    def render(self) -> str:
        return "\n".join(self._lines) + "\n"

    def text(self, value: object) -> None:
        self._emit(escape(value))

    def raw(self, markup: str) -> None:
        self._emit(markup)

    def doctype(self) -> None:
        self._emit("<!DOCTYPE html>")

    def __getattr__(self, name: str):
        """Ruby's define_method + method_missing in one hook.

        Known tags and names with an underscore (custom elements) become element builders.
        """
        if name not in TAGS and "_" not in name.strip("_"):
            raise AttributeError(name)
        tag = name.rstrip("_").replace("_", "-")

        def builder(content: object = None, **attrs: object):
            return self._element(tag, content, attrs)

        return builder

    def _element(self, tag: str, content: object, attrs: dict):
        open_tag = f"<{tag}{self._attributes(attrs)}>"
        if tag in VOID_TAGS:
            self._emit(open_tag)
            return None
        if content is None:
            return self._block(tag, open_tag)  # use with `with`
        self._emit(f"{open_tag}{escape(content)}</{tag}>")
        return None

    @contextmanager
    def _block(self, tag: str, open_tag: str) -> Iterator[None]:
        self._emit(open_tag)
        self._depth += 1
        try:
            yield
        finally:
            self._depth -= 1
            self._emit(f"</{tag}>")

    @staticmethod
    def _attributes(attrs: dict) -> str:
        parts = []
        for key, value in attrs.items():
            name = key.rstrip("_").replace("_", "-")
            if value is None or value is False:
                continue
            parts.append(f" {name}" if value is True else f' {name}="{escape(value)}"')
        return "".join(parts)

    def _emit(self, line: str) -> None:
        self._lines.append(INDENT * self._depth + line)
