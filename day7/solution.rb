module Day7
  extend self

  def part1(input)
    instructions = input.each_line(chomp: true).to_h { |line| line.split(" is ", 2) }

    coordinates = Hash.new do |resolved, name|
      resolved[name] = resolve(instructions.fetch(name), resolved)
    end

    coordinates["SHOVEL"].rect
  end

  private

  def resolve(instruction, coordinates)
    case instruction.split
    in ["at", point]
      parse_point(point)
    in [offset, "from", origin]
      coordinates[origin] + parse_point(offset)
    in ["between", left, "and", right]
      (coordinates[left] + coordinates[right]).quo(2)
    end
  end

  def parse_point(point)
    x, y = point.split(",").map { |value| Integer(value, 10) }
    Complex(x, y)
  end
end

if __FILE__ == $0
  require_relative "../solution_runner"
  SolutionRunner.run(Day7, part1: [10185, 13797])
end
