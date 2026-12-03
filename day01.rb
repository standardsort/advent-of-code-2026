# frozen_string_literal: true

IDS = File.read('inputs/day01.txt').split.map(&:to_i).freeze

def part1 = IDS.tally.sort_by { -it[1] }.take(3).map(&:first).reduce(1, &:*)

puts "Part 1: #{part1}"
