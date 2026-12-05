# frozen_string_literal: true

BARCODES = File.read("inputs/day04.txt").split.freeze

InvalidMergeError = Class.new(StandardError)

def merge_char(dst, src)
  return dst if src == dst || src == "?" || src.nil?
  return src if dst == "?"

  raise InvalidMergeError
end

def fold(code, len)
  code.each_slice(len).reduce do |result, part|
    result.zip(part).map { merge_char(*it) }
  end
rescue InvalidMergeError
  nil
end

def letters(code) = code.uniq.count { it != "?" }

def search(code, chars) = (chars..code.length).find { |len| fold(code, len) }

def solve(barcodes)
  barcodes.map(&:chars)
          .map { [it, letters(it)] }
          .map { |code, chars| chars.zero? ? 1 : search(code, chars) }
          .sum
end

def part1 = solve(BARCODES)
def part2 = solve([BARCODES.join])

puts "Part 1: #{part1}"
puts "Part 2: #{part2}"
