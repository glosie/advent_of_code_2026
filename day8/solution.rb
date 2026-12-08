module Day8
  extend self

  PART_2_OFFSET = 100_000_000_000_000

  def part1(input)
    seed, start, length = parse_input(input)
    password_at(seed, start, length)
  end

  def part2(input)
    seed, start, length = parse_input(input)
    password_at(seed, start + PART_2_OFFSET, length)
  end

  private

  def password_at(seed, start, length)
    (start...(start + length)).map { |position| letter_at(seed, position) }.join
  end

  def letter_at(seed, position)
    while position > seed.length
      offset = position - seed.length - 1
      step = (Integer.sqrt(8 * offset + 1) + 1) / 2
      last_offset = step * (step + 1) / 2 - 1

      position = step + (last_offset - offset)
    end

    seed[position - 1]
  end

  def parse_input(input)
    values = input.each_line(chomp: true).to_h { it.split(": ", 2) }
    seed, start, length = values.fetch_values("Seed", "Password start", "Password length")
    [seed, Integer(start, 10), Integer(length, 10)]
  end
end

if __FILE__ == $0
  require_relative "../solution_runner"
  SolutionRunner.run(Day8, part1: "dceacbed", part2: "edebcaac")
end
