# frozen_string_literal: true

TREES = File.read('inputs/day03.txt')
            .split
            .to_enum
            .with_index
            .flat_map do |row, y|
              row.each_char.with_index.filter_map { |ch, x| [y, x] if ch == '#' }
            end
            .to_set
            .freeze

MAX_ROW = TREES.map(&:first).max
MAX_COL = TREES.map(&:last).max

def corners(pos, delta)
  [[0, delta], [delta, 0], [0, -delta]].reduce([pos]) do |arr, d|
    yx = arr.last
    arr << [yx[0] + d[0], yx[1] + d[1]]
  end.drop(1)
end

def squares(pos) = (1..(MAX_COL - pos[1])).map { corners(pos, it) }

def part1
  TREES.flat_map { squares(it) }
       .filter { it.all?(TREES.method(:include?)) }
       .count
end

puts "Part 1: #{part1}"
