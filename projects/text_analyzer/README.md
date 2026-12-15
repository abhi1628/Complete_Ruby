# Text analyzer

Reads a text and reports word, sentence and syllable counts, average lengths, lexical density, the Flesch reading-ease score, the most common words and word pairs.

**Ruby ideas on show:** regex `scan`/`split`, `tally`, `each_cons`, `sort_by` with tie-breaking, `case` with ranges, `OptionParser`, reading from a file or stdin.
**Python twin:** `re`, `Counter`, `zip`, `argparse`.

```bash
ruby projects/text_analyzer/analyze.rb                    # analyses sample.txt
ruby projects/text_analyzer/analyze.rb my_essay.txt --top 10
cat my_essay.txt | ruby projects/text_analyzer/analyze.rb - --json

python projects/text_analyzer/analyze.py --json
```

The Ruby and Python versions implement the same rules, and `test/parity_test.rb` checks that their `--json` reports are identical.

| File | What it does |
|---|---|
| `lib/text_analyzer.rb` / `text_analyzer.py` | The analysis functions |
| `analyze.rb` / `analyze.py` | Command-line front end |
| `sample.txt` | A short sample text |
| `test/text_analyzer_test.rb` / `test/test_text_analyzer.py` | Unit tests in both languages |

The syllable counter is a heuristic (vowel groups minus a silent final "e"), so scores are estimates, like every Flesch calculator.

## Ideas to extend it

1. Add the Flesch-Kincaid grade level and the Gunning fog index.
2. Compare two texts and list the words only one of them uses.
3. Accept several files and print a table, one row per file.
