# frozen_string_literal: true

GRID = File.readlines("inputs/day06.txt")
           .map { it.split(/[-,\n]/).map(&:to_i) }
           .each_with_object(Hash.new { |h, k| h[k] = Set.new }) do |light, grid|
             id, *conns = light
             conns.each do |c|
               grid[id] << c
               grid[c] << id
             end
           end

SIDE_LENGTH = Math.sqrt(GRID.length).to_i

def find(id, row, visited)
  node = (GRID[id] - visited).min_by { GRID[it].length }
  visited << node
  row << node
end

def record(h, row, row_num) = row.each_index { |i| h[row[i]] = [i, row_num] }

LIGHTS = {}.tap do |h|
  corner = GRID.find { it[1].length == 2 }.first
  row = [corner, GRID[corner].first]
  visited = Set.new(row)

  (row.length...SIDE_LENGTH).each { find(row.last, row, visited) }
  record(h, row, 0)

  (1...SIDE_LENGTH).reduce(row) do |above, r|
    above.reduce([]) { |row, id| find(id, row, visited) }.tap { record(h, it, r) }
  end
end.freeze

def flip_y(h) = h.transform_values { |x, y| [x, SIDE_LENGTH - y - 1] }
def translate_y(dy, h) = h.transform_values { |x, y| [x, y + dy] }
def translate_x(dx, h) = h.transform_values { |x, y| [x + dx, y] }

def part1 = LIGHTS.find { it[1] == [SIDE_LENGTH / 2, SIDE_LENGTH / 2] }.first
def part2 = translate_x(20, translate_y(26, flip_y(LIGHTS.slice(1, 2, 3, 2026))))[2026].join(",")

puts "Part 1: #{part1}"
puts "Part 2: #{part2}"
