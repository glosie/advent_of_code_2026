module Day3
  module_function

  def part1(input)
    count_squares(input, include_rotated: false)
  end

  def part2(input)
    count_squares(input, include_rotated: true)
  end

  def count_squares(input, include_rotated: false)
    grid = parse_input(input)
    height = grid.length
    width = grid.first&.length || 0

    row_masks = grid.map { |row| row.reverse.tr(".#", "01").to_i(2) }

    (1...[width, height].min).sum do |bounding_size|
      vertical_offsets = include_rotated ? (0...bounding_size) : [0]

      vertical_offsets.sum do |side_dy|
        side_dx = bounding_size - side_dy

        # relative to the bounding box:
        #   top:    (side_dy, 0)
        #   right:  (bounding_size, side_dy)
        #   bottom: (side_dx, bounding_size)
        #   left:   (0, side_dx)
        (0...(height - bounding_size)).sum do |top|
          # shift corner positions to the bounding box's leftmost column
          square_starts =
            (row_masks[top] >> side_dy) &
            (row_masks[top + bounding_size] >> side_dx)

          next 0 if square_starts.zero?

          square_starts &=
            (row_masks[top + side_dy] >> bounding_size) &
            row_masks[top + side_dx]

          next 0 if square_starts.zero?

          square_starts.to_s(2).count("1")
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
