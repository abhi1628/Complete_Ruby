"""Lesson 14.03 - The iterator protocol (Python twin of 03_enumerable.rb).

Write __iter__ and every built-in (sorted, max, sum, any, itertools...) works with your class.
"""

from collections.abc import Iterator
from dataclasses import dataclass
from itertools import groupby, islice
from typing import Self


@dataclass
class Song:
    title: str
    artist: str
    seconds: int


class Playlist:
    def __init__(self) -> None:
        self._songs: list[Song] = []

    def add(self, title: str, artist: str, seconds: int) -> Self:
        self._songs.append(Song(title, artist, seconds))
        return self

    def __iter__(self) -> Iterator[Song]:  # the only method needed
        return iter(self._songs)


def build_playlist() -> Playlist:
    return (
        Playlist()
        .add("Ruby Tuesday", "Stones", 198)
        .add("Snake Charmer", "Band B", 241)
        .add("Gemstone", "Band A", 175)
        .add("Long Jam", "Band A", 612)
    )


def main() -> None:
    songs = build_playlist()
    print(f"titles: {[s.title for s in songs]}")
    print(f"longest: {max(songs, key=lambda s: s.seconds).title}")
    print(f"total minutes: {round(sum(s.seconds for s in songs) / 60, 1)}")
    by_artist = sorted(songs, key=lambda s: s.artist)
    print(f"by artist: { {a: [s.title for s in g] for a, g in groupby(by_artist, key=lambda s: s.artist)} }")
    print(f"under 4 min: {[s.title for s in songs if s.seconds < 240]}")
    print(f"sorted: {[s.title for s in sorted(songs, key=lambda s: s.seconds)]}")
    print(f"first 2: {[s.title for s in islice(songs, 2)]}, any Gemstone? {any(s.title == 'Gemstone' for s in songs)}")
    print(f"numbered: {[f'{i}.{s.title}' for i, s in enumerate(songs, 1)][:2]}")


if __name__ == "__main__":
    main()
