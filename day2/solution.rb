module Day2
  module_function

  def part1(input)
    colors = "roygbv"
    current = 0

    input.strip.each_char.sum do |color|
      target = colors.index(color)
      distance = (target - current) % colors.length
      current = target

      distance.zero? ? colors.length : distance
    end
  end

  def part2(input)
    counts = input.strip.each_char.tally
    program = "rvbgyo".each_char.map { |color| color * counts.fetch(color, 0) }.join
    part1(program)
  end

  def parse_input(input)
    input.lines(chomp: true)
  end
end

if __FILE__ == $0
  require_relative "../solution_runner"
  SolutionRunner.run(Day2, part1: 16, part2: nil)
end
