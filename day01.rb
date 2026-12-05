# frozen_string_literal: true

IDS = File.read("inputs/day01.txt").split.map(&:to_i).freeze

def product_by(&) = IDS.tally.sort_by(&).take(3).map(&:first).reduce(1, &:*)

def part1 = product_by { -it[1] }

def part2 = product_by { it[1] }

puts "Part 1: #{part1}"
puts "Part 2: #{part2}"
