"""pytest twin of text_analyzer_test.rb."""

import pytest
from text_analyzer import analyze, bigrams, reading_level, sentences, syllables, top, words


def test_words_keep_apostrophes_and_ignore_numbers():
    assert words("Don't stop me now 42!") == ["don't", "stop", "me", "now"]


def test_sentences():
    assert sentences("Hi! Who are you?? Bye...") == ["Hi", "Who are you", "Bye"]


@pytest.mark.parametrize(
    ("word", "n"), [("cat", 1), ("make", 1), ("table", 2), ("banana", 3), ("rhythm", 1), ("queue", 1)]
)
def test_syllables(word, n):
    assert syllables(word) == n


def test_reading_levels():
    assert reading_level(95) == "very easy"
    assert reading_level(65.2) == "plain English"
    assert reading_level(-10) == "very difficult"


def test_top_breaks_ties_alphabetically():
    assert top(["c", "b", "a", "b"], 3) == [["b", 2], ["a", 1], ["c", 1]]


def test_bigrams_stay_inside_sentences():
    assert bigrams("The red fox. A blue bird.") == ["red fox", "blue bird"]


def test_analyze_simple_text():
    report = analyze("The cat sat. The cat ran!")
    assert report["words"] == 6
    assert report["sentences"] == 2
    assert report["top_words"][:3] == [["cat", 2], ["ran", 1], ["sat", 1]]
    assert report["flesch_reading_ease"] > 90


def test_empty_text():
    report = analyze("")
    assert report["words"] == 0
    assert report["longest_word"] == ""
    assert report["flesch_reading_ease"] == 0.0
