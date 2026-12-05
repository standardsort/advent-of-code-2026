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

def part1
  BARCODES.map do |barcode|
    code = barcode.chars
    chars = code.uniq.count { it != "?" }
    next 1 if chars.zero?

    (chars..code.length).find { |len| fold(code, len) }
  end
  .sum
end

puts "Part 1: #{part1}"
