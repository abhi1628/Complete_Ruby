"""Text statistics and readability - Python twin of lib/text_analyzer.rb."""

from __future__ import annotations

import re
from collections import Counter

STOPWORDS = frozenset(
    """a an and are as at be but by for from has have i in is it its of on or so
    that the their them they this to was were what when which who why will with
    you your than then just only can do""".split()
)
WORD = re.compile(r"[a-z]+(?:'[a-z]+)?")
SENTENCE_END = re.compile(r"[.!?]+")


def words(text: str) -> list[str]:
    return WORD.findall(text.lower())


def sentences(text: str) -> list[str]:
    return [s.strip() for s in SENTENCE_END.split(text) if s.strip()]


def syllables(word: str) -> int:
    count = len(re.findall(r"[aeiouy]+", word))
    if word.endswith("e") and not word.endswith("le") and count > 1:
        count -= 1
    return max(count, 1)


def flesch(word_count: int, sentence_count: int, syllable_count: int) -> float:
    if word_count == 0 or sentence_count == 0:
        return 0.0
    return 206.835 - 1.015 * word_count / sentence_count - 84.6 * syllable_count / word_count


def reading_level(score: float) -> str:
    if score >= 90:
        return "very easy"
    if score >= 70:
        return "easy"
    if score >= 60:
        return "plain English"
    if score >= 50:
        return "fairly difficult"
    if score >= 30:
        return "difficult"
    return "very difficult"


def top(items: list[str], n: int) -> list[list]:
    ranked = sorted(Counter(items).items(), key=lambda kv: (-kv[1], kv[0]))
    return [[item, count] for item, count in ranked[:n]]


def bigrams(text: str) -> list[str]:
    """Pairs of neighbouring content words, never crossing a sentence boundary."""
    pairs = []
    for sentence in sentences(text):
        content = [w for w in words(sentence) if w not in STOPWORDS]
        pairs += [f"{a} {b}" for a, b in zip(content, content[1:], strict=False)]
    return pairs


def analyze(text: str, top_n: int = 5) -> dict:
    ws, ss = words(text), sentences(text)
    syl = sum(syllables(w) for w in ws)
    score = flesch(len(ws), len(ss), syl)
    content = [w for w in ws if w not in STOPWORDS]
    unique = len(set(ws))
    return {
        "words": len(ws),
        "unique_words": unique,
        "sentences": len(ss),
        "characters": len(re.sub(r"\s", "", text)),
        "syllables": syl,
        "avg_word_length": round(sum(map(len, ws)) / len(ws), 2) if ws else 0.0,
        "avg_sentence_length": round(len(ws) / len(ss), 2) if ss else 0.0,
        "lexical_density": round(unique / len(ws), 3) if ws else 0.0,
        "flesch_reading_ease": round(score, 1),
        "reading_level": reading_level(score),
        "longest_word": max(ws, key=lambda w: (len(w), w), default=""),
        "top_words": top(content, top_n),
        "top_bigrams": top(bigrams(text), 3),
    }


def format_report(report: dict) -> str:
    width = max(map(len, report))
    lines = []
    for key, value in report.items():
        shown = ", ".join(f"{item} ({count})" for item, count in value) if isinstance(value, list) else value
        lines.append(f"{key.replace('_', ' '):<{width}}  {shown}")
    return "\n".join(lines)
