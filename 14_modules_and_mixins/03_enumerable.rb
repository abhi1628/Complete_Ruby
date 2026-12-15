# frozen_string_literal: true

# Lesson 14.03 - Write each, get 50+ methods: the Enumerable mixin
# Python twin: 03_enumerable.py

class Playlist
  include Enumerable

  Song = Struct.new(:title, :artist, :seconds)

  def initialize = @songs = []

  def add(title, artist, seconds)
    @songs << Song.new(title, artist, seconds)
    self
  end

  # The only method Enumerable needs:
  def each(&)
    return enum_for(:each) unless block_given?

    @songs.each(&)
    self
  end
end

def build_playlist
  Playlist.new
          .add('Ruby Tuesday', 'Stones', 198)
          .add('Snake Charmer', 'Band B', 241)
          .add('Gemstone', 'Band A', 175)
          .add('Long Jam', 'Band A', 612)
end

def main
  list = build_playlist
  puts "titles: #{list.map(&:title).inspect}"
  puts "longest: #{list.max_by(&:seconds).title}"
  puts "total minutes: #{(list.sum(&:seconds) / 60.0).round(1)}"
  puts "by artist: #{list.group_by(&:artist).transform_values { |s| s.map(&:title) }}"
  puts "under 4 min: #{list.select { |s| s.seconds < 240 }.map(&:title)}"
  puts "sorted: #{list.sort_by(&:seconds).map(&:title)}"
  puts "first 2: #{list.first(2).map(&:title)}, include Gemstone? #{list.any? { |s| s.title == 'Gemstone' }}"
  puts "each_slice(2): #{list.each_slice(2).map { |pair| pair.map(&:title) }}"
  puts "numbered: #{list.each.with_index(1).map { |s, i| "#{i}.#{s.title}" }.first(2)}"
end

main if __FILE__ == $PROGRAM_NAME
