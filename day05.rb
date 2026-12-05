# frozen_string_literal: true

Op = Data.define(:name, :f)

OPERATIONS = {
  /bksp/ => -> { Op.new(:bksp, ->(d) { d.length == 1 ? "0" : d[...-1] }) },
  /oct/ => -> { Op.new(:oct, ->(d) { d.to_i.to_s(8) }) },
  /(\d)->(\d)/ => ->(a, b) { Op.new(:"->", ->(d) { d.gsub(a.to_s, b.to_s) }) },
  %r{/(\d)} => ->(n) { Op.new(:/, ->(d) { (d.to_f / n).floor.to_s }) },
  /\*(\d)/ => ->(n) { Op.new(:*, ->(d) { (d.to_i * n).to_s }) },
  /(\d)/ => ->(n) { Op.new(:num, ->(d) { "#{d unless d == '0'}#{n}" }) }
}.freeze

def action(btn)
  re, f = OPERATIONS.find { |k, _| k.match?(btn) }
  f.call(*re.match(btn)[1..].map(&:to_i))
end

BUTTONS = File.read("inputs/day05.txt")
              .split(/[\[\] \n]/)
              .reject(&:empty?)
              .map { action(it) }
              .freeze

def bfs
  Set.new.tap do |visited|
    work = BUTTONS.map { [it] }
    until work.empty?
      buttons = work.slice!(0)
      display = buttons.reduce("0") { |d, op| op.f.call(d) }
      next if visited.include?(display) || !yield(display, buttons)

      visited.add(display)
      BUTTONS.each { |b| work << (buttons + [b]) }
    end
  end
end

def solve(&) = bfs(&).map(&:to_i).sum
def part1 = solve { |_, buttons| buttons.length <= 3 }
def part2 = solve { |display, _| display.length <= 4 }

puts "Part 1: #{part1}"
puts "Part 2: #{part2}"
