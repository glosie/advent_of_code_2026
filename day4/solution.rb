module Day4
  module_function

  def part1(input)
    parse_input(input).sum { |barcode| minimum_instructions(barcode) }
  end

  def part2(input)
    minimum_instructions(parse_input(input).join)
  end

  def minimum_instructions(barcode)
    colors = barcode.chars

    (1..colors.length).find do |pattern_length|
      pattern = Array.new(pattern_length)

      colors.each_with_index.all? do |color, index|
        next true if color == "?"

        slot = index % pattern_length
        next false if pattern[slot] && pattern[slot] != color

        pattern[slot] = color
      end
    end
  end

  def parse_input(input)
    input.lines(chomp: true)
  end
end

if __FILE__ == $0
  require_relative "../solution_runner"
  SolutionRunner.run(Day4, part1: 16, part2: 16)
end
