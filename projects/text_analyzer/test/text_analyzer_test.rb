# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/text_analyzer'

class TextAnalyzerTest < Minitest::Test
  def test_words_keep_apostrophes_and_ignore_numbers
    assert_equal %w[don't stop me now], TextAnalyzer.words("Don't stop me now 42!")
  end

  def test_sentences
    assert_equal ['Hi', 'Who are you', 'Bye'], TextAnalyzer.sentences('Hi! Who are you?? Bye...')
  end

  def test_syllables
    { 'cat' => 1, 'make' => 1, 'table' => 2, 'banana' => 3, 'rhythm' => 1, 'queue' => 1 }.each do |word, n|
      assert_equal n, TextAnalyzer.syllables(word), word
    end
  end

  def test_reading_levels
    assert_equal 'very easy', TextAnalyzer.reading_level(95)
    assert_equal 'plain English', TextAnalyzer.reading_level(65.2)
    assert_equal 'very difficult', TextAnalyzer.reading_level(-10)
  end

  def test_top_breaks_ties_alphabetically
    assert_equal [['b', 2], ['a', 1], ['c', 1]], TextAnalyzer.top(%w[c b a b], 3)
  end

  def test_bigrams_stay_inside_sentences
    assert_equal ['red fox', 'blue bird'], TextAnalyzer.bigrams('The red fox. A blue bird.')
  end

  def test_analyze_simple_text
    report = TextAnalyzer.analyze('The cat sat. The cat ran!')
    assert_equal 6, report['words']
    assert_equal 2, report['sentences']
    assert_equal [['cat', 2], ['ran', 1], ['sat', 1]], report['top_words'].first(3)
    assert_operator report['flesch_reading_ease'], :>, 90
  end

  def test_empty_text
    report = TextAnalyzer.analyze('')
    assert_equal 0, report['words']
    assert_equal '', report['longest_word']
    assert_in_delta 0.0, report['flesch_reading_ease']
  end
end
