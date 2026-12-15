# frozen_string_literal: true

# Text statistics and readability. The Python twin (text_analyzer.py) uses the
# same rules, and the test suite checks that both produce the same report.
module TextAnalyzer
  STOPWORDS = %w[
    a an and are as at be but by for from has have i in is it its of on or so
    that the their them they this to was were what when which who why will with
    you your than then just only can do
  ].to_set.freeze

  WORD = /[a-z]+(?:'[a-z]+)?/
  SENTENCE_END = /[.!?]+/

  module_function

  def words(text) = text.downcase.scan(WORD)

  def sentences(text) = text.split(SENTENCE_END).map(&:strip).reject(&:empty?)

  # Rough English syllable count: groups of vowels, minus a silent final "e".
  def syllables(word)
    count = word.scan(/[aeiouy]+/).size
    count -= 1 if word.end_with?('e') && !word.end_with?('le') && count > 1
    [count, 1].max
  end

  # Flesch reading ease: higher is easier (60-70 is plain English).
  def flesch(word_count, sentence_count, syllable_count)
    return 0.0 if word_count.zero? || sentence_count.zero?

    206.835 - (1.015 * word_count / sentence_count) - (84.6 * syllable_count / word_count)
  end

  def reading_level(score)
    case score
    when 90.. then 'very easy'
    when 70...90 then 'easy'
    when 60...70 then 'plain English'
    when 50...60 then 'fairly difficult'
    when 30...50 then 'difficult'
    else 'very difficult'
    end
  end

  # Most common items, ties broken alphabetically so the result is stable.
  def top(items, n) = items.tally.sort_by { |item, count| [-count, item] }.first(n)

  # Pairs of neighbouring content words, never crossing a sentence boundary.
  def bigrams(text)
    sentences(text).flat_map do |sentence|
      words(sentence).reject { |w| STOPWORDS.include?(w) }.each_cons(2).map { |pair| pair.join(' ') }
    end
  end

  def analyze(text, top_n: 5)
    ws = words(text)
    ss = sentences(text)
    syl = ws.sum { |w| syllables(w) }
    score = flesch(ws.size, ss.size, syl)
    content = ws.reject { |w| STOPWORDS.include?(w) }
    {
      'words' => ws.size,
      'unique_words' => ws.uniq.size,
      'sentences' => ss.size,
      'characters' => text.gsub(/\s/, '').length,
      'syllables' => syl,
      'avg_word_length' => ws.empty? ? 0.0 : (ws.sum(&:length).to_f / ws.size).round(2),
      'avg_sentence_length' => ss.empty? ? 0.0 : (ws.size.to_f / ss.size).round(2),
      'lexical_density' => ws.empty? ? 0.0 : (ws.uniq.size.to_f / ws.size).round(3),
      'flesch_reading_ease' => score.round(1),
      'reading_level' => reading_level(score),
      'longest_word' => ws.max_by { |w| [w.length, w] } || '',
      'top_words' => top(content, top_n).map { |w, c| [w, c] },
      'top_bigrams' => top(bigrams(text), 3).map { |b, c| [b, c] }
    }
  end

  def format_report(report)
    width = report.keys.map(&:length).max
    report.map do |key, value|
      shown = value.is_a?(Array) ? value.map { |item, count| "#{item} (#{count})" }.join(', ') : value
      "#{key.tr('_', ' ').ljust(width)}  #{shown}"
    end.join("\n")
  end
end
