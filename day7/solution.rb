module Day7
  extend self

  def part1(input) = locate(input, "SHOVEL")
  def part2(input) = locate(input, "X")

  private

  def locate(input, target)
    pivots = {}

    input.each_line do |line|
      terms, rhs = parse_equation(line)
      rhs = reduce!(terms, rhs, pivots)

      if terms.empty?
        raise ArgumentError, "The instructions are inconsistent" unless rhs.zero?
        next
      end

      pivots[terms.keys.min] = [terms, rhs]
    end

    terms = Hash.new(0).merge!(target => 1)
    rhs = reduce!(terms, Complex(0), pivots)
    raise ArgumentError, "The coordinates of #{target} are not determined" unless terms.empty?

    (-rhs).rect.map { |value| value.denominator == 1 ? value.numerator : value }
  end

  def reduce!(terms, rhs, pivots)
    while (pivot = terms.keys.min) && (basis = pivots[pivot])
      row, row_rhs = basis
      factor = terms[pivot].quo(row[pivot])

      row.each do |name, weight|
        terms[name] -= factor * weight
        terms.delete(name) if terms[name].zero?
      end

      rhs -= factor * row_rhs
    end

    rhs
  end

  def parse_equation(line)
    terms = Hash.new(0)

    rhs = case line.split
    in [name, "is", "at", coordinate]
      terms[name] = 1
      parse_point(coordinate)
    in [name, "is", offset, "from", origin]
      terms[name] += 1
      terms[origin] -= 1
      parse_point(offset)
    in [name, "is", "between", left, "and", right]
      terms[name] += 2
      terms[left] -= 1
      terms[right] -= 1
      Complex(0)
    end

    [terms.delete_if { |_, weight| weight.zero? }, rhs]
  end

  def parse_point(point)
    Complex(*point.split(",").map { |value| Integer(value, 10) })
  end
end

if __FILE__ == $0
  require_relative "../solution_runner"
  SolutionRunner.run(Day7, part1: [10185, 13797])
end
