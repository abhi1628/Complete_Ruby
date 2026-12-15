# 04 · String methods

Comparing, freezing, measuring, indexing, slicing and searching strings.

## Lessons

| Ruby | Python twin | Topic | Original file |
|---|---|---|---|
| [01_compare_strings.rb](01_compare_strings.rb) | [01_compare_strings.py](01_compare_strings.py) | Comparing strings with == | `compare_str_1.rb` |
| [02_equality_methods.rb](02_equality_methods.rb) | [02_equality_methods.py](02_equality_methods.py) | ==, eql?, equal? and casecmp? | `compare_str_2.rb` |
| [03_immutable_strings.rb](03_immutable_strings.rb) | [03_immutable_strings.py](03_immutable_strings.py) | Frozen (immutable) strings | `immutable_str.rb` |
| [04_string_length.rb](04_string_length.rb) | [04_string_length.py](04_string_length.py) | String length | `string_length.rb` ("sting" typo fixed) |
| [05_string_index.rb](05_string_index.rb) | [05_string_index.py](05_string_index.py) | Walking through a string by index | `string_index.rb` |
| [06_substring.rb](06_substring.rb) | [06_substring.py](06_substring.py) | Substrings and ranges | `substring.rb` |
| [07_count_vowels.rb](07_count_vowels.rb) | [07_count_vowels.py](07_count_vowels.py) | Counting vowels | `count_vowels.rb` |
| [08_common_methods.rb](08_common_methods.rb) | [08_common_methods.py](08_common_methods.py) | Everyday string methods | new |

Run a lesson and its twin side by side:

```bash
ruby 04_string_methods/01_compare_strings.rb
python 04_string_methods/01_compare_strings.py
```

## Ruby vs Python

| Task | Ruby | Python |
|---|---|---|
| Equal text | `a == b` | `a == b` |
| Same object | `a.equal?(b)` | `a is b` |
| Ignore case | `a.casecmp?(b)` | `a.casefold() == b.casefold()` |
| Order | `a <=> b` | `(a > b) - (a < b)` |
| Freeze | `s.freeze` | always immutable |
| Length | `s.length` | `len(s)` |
| Remove chars | `s.delete(' ')` | `s.replace(' ', '')` |
| Out-of-range index | `s[100] # => nil` | `s[100]` raises IndexError |
| Inclusive slice | `s[2..7]` | `s[2:8]` |
| Exclusive slice | `s[2...7]` | `s[2:7]` |
| Regex count | `s.scan(/[aeiou]/i).count` | `len(re.findall(...))` |
| Translate chars | `s.tr('el', 'ip')` | `s.translate(str.maketrans('el', 'ip'))` |
| Mutating version | `s.upcase!` | none |

## Watch out

- `..` includes the end and `...` excludes it. Python slices always exclude the end, so Ruby `s[2..7]` is Python `s[2:8]`.
- Bang methods (`upcase!`, `sort!`) mutate and may return `nil` when nothing changed. Don't chain them.
- `'straße'.casecmp?('STRASSE')` is true: Unicode case folding, same as Python's `casefold()`.

## Exercises

1. Write `capitalize_words(text)` without using `split` (hint: `gsub` with a block).
2. Count consonants, digits and spaces in a string in one pass using `each_char` and a `case`.
3. Write `caesar(text, shift)` using `tr` in Ruby and `str.translate` in Python.
