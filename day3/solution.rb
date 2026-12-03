require "set"

module Day3
  module_function

  def part1(input)
    count_squares(input)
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

  def count_squares(input)
    grid = parse_input(input)
    height = grid.length
    width = grid.first&.length || 0

    # bit x represents column x
    rows = grid.map { |row| row.reverse.tr(".#", "01").to_i(2) }

    (1...[width, height].min).sum do |span|
      offsets = [0]

      offsets.sum do |b|
        # a side moves (a, b); its perpendicular moves (-b, a)
        a = span - b

        (0...height - span).sum do |y|
          # shift all four corners to the square's leftmost column
          matches =
            (rows[y] >> b) &
            (rows[y + b] >> span) &
            rows[y + a] &
            (rows[y + span] >> a)

          matches.to_s(2).count("1")
        end
      end
    end
  end

  def parse_input(input)
    input.lines(chomp: true)
  end
end

if __FILE__ == $0
  require_relative "../solution_runner"
  SolutionRunner.run(Day3, part1: 30, part2: 5)
end
