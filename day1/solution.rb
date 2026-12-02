module Day1
  module_function

  def part1(input)
    parse_input(input).tally.max_by(3, &:last).map(&:first).reduce(:*)
  end

  def part2(input)
    parse_input(input).tally.min_by(3, &:last).map(&:first).reduce(:*)
  end

  def parse_input(input)
    input.each_line.map(&:to_i)
  end
end

if __FILE__ == $0
  require_relative "../solution_runner"
  SolutionRunner.run(Day1, part1: 186276, part2: 193050)
end
