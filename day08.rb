# frozen_string_literal: true

SEED, *rest = File.read("inputs/day08.txt")
                  .match(/: (\w+).+: (\d+).+: (\d+)/m)
                  .captures

START, LENGTH = rest.map(&:to_i)

def lengths(start, finish)
  [start].tap { |arr| arr << (arr.last + arr.length) until arr.last > finish }
end

def char(pos, lengths)
  until pos < SEED.length
    step = lengths.bsearch_index { it > pos }
    pos = (2 * (step - 1)) - (pos - lengths[step - 1])
  end
  SEED[pos]
end

def solve(start)
  i = start - 1
  j = i + LENGTH
  ls = lengths(SEED.length, j + 1)
  (i...j).map { char(it, ls) }.join
end

puts "Part 1: #{solve(START)}"
puts "Part 2: #{solve(START + 100_000_000_000_000)}"
