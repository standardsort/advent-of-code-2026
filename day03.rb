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
  dy, dx = delta
  [[dy, dx], [dx, -dy], [-dy, -dx]].reduce([pos]) do |arr, d|
    yx = arr.last
    arr << [yx[0] + d[0], yx[1] + d[1]]
  end.drop(1)
end

def squares(pos, row_end)
  col_end = MAX_COL - pos[1]
  (0...row_end).to_a.product((1..col_end).to_a).map { corners(pos, it) }
end

def solve(coll, row_end)
  coll.flat_map { squares(it, row_end) }
      .filter { it.all?(TREES.method(:include?)) }
      .count
end

def part1 = solve(TREES, 1)

def part2 = solve(TREES.lazy, MAX_ROW)

puts "Part 1: #{part1}"
puts "Part 2: #{part2}"
