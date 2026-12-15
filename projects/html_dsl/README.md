# HTML builder DSL

Write HTML as Ruby code:

```ruby
HtmlDsl.build do
  ul(class: 'langs') do
    %w[Ruby Python].each { |lang| li lang }
  end
end
```

**Ruby ideas on show:** `instance_eval` (so a block runs "inside" the builder), `define_method` for every tag, `method_missing` + `respond_to_missing?` for custom elements, keyword arguments for attributes, HTML escaping. This is how gems like Builder, Nokogiri and Rails' form helpers feel so natural.

**Python twin:** Python has no blocks or `instance_eval`, so nesting uses `with` blocks and `__getattr__`:

```python
doc = HtmlBuilder()
with doc.ul(class_="langs"):
    for lang in ["Ruby", "Python"]:
        doc.li(lang)
```

```bash
ruby projects/html_dsl/demo.rb               # prints the "Ruby vs Python" page
ruby projects/html_dsl/demo.rb page.html     # writes it to a file
python projects/html_dsl/demo.py page.html   # byte-for-byte the same page
```

![The generated page](../../docs/images/html_dsl_page.png)

Attribute rules: `class_:` becomes `class`, `data_id:` becomes `data-id`, `true` renders a bare attribute (`checked`), `false` and `nil` are left out. Text and attribute values are always escaped; use `raw` for trusted HTML.

## Ideas to extend it

1. Add a `form` helper that builds labelled inputs from a hash.
2. Add a "compact" mode that renders without indentation.
3. Build the README's lesson tables with the DSL.
