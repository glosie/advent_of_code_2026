require "set"

module Day3
  module_function

  def part1(input)
    grid = parse_input(input)
    height = grid.length
    width = grid.first&.length || 0

    grid.each_with_index.sum do |row, top|
      row.each_char.with_index.sum do |cell, left|
        next 0 unless cell == "#"

        max_side_length = [width - left - 1, height - top - 1].min

        (1..max_side_length).count do |side_length|
          bottom = top + side_length
          right = left + side_length

          row[right] == "#" &&
            grid[bottom][left] == "#" &&
            grid[bottom][right] == "#"
        end
      end
    end
  end

  def part2(input)
    trees = Set.new
    parse_input(input).each_with_index do |row, y|
      row.each_char.with_index do |cell, x|
        trees.add([x, y]) if cell == "#"
      end
    end

    diagonals = trees.to_a.combination(2).count do |(x1, y1), (x2, y2)|
      dx = x2 - x1
      dy = y2 - y1
      x_sum = x1 + x2
      y_sum = y1 + y2

      next false unless (x_sum - dy).even? && (y_sum + dx).even?

      trees.include?([(x_sum - dy) / 2, (y_sum + dx) / 2]) &&
        trees.include?([(x_sum + dy) / 2, (y_sum - dx) / 2])
    end

    diagonals / 2
  end

  def parse_input(input)
    input.lines(chomp: true)
  end
end

if __FILE__ == $0
  require_relative "../solution_runner"
  SolutionRunner.run(Day3, part1: 30, part2: 5)
end
