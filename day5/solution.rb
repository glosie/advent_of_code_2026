require "set"

module Day5
  module_function

  def part1(input)
    buttons = parse_input(input)
    reachable = Set[0]

    3.times do
      reachable.merge(buttons.flat_map { |button| reachable.map(&button) })
    end

    reachable.sum
  end


  def part2(input)
    buttons = parse_input(input)
    reachable = Set[0]
    stack = [0]

    until stack.empty?
      value = stack.pop

      buttons.each do |button|
        result = button.call(value)
        next if result > 9999
        next unless reachable.add?(result)

        stack << result
      end
    end

    reachable.sum
  end

  def parse_input(input)
    input.scan(/\[([^\]]+)\]/).map { |(button)| parse_button(button) }
  end

  def parse_button(button)
    case button
    when "oct"              then ->(v) { v.to_s(8).to_i }
    when "bksp"             then ->(v) { v / 10 }
    when /\A\d+\z/          then ->(v) { "#{v}#{button}".to_i }
    when /\A\*(\d+)\z/      then n = $1.to_i;       ->(v) { v * n }
    when /\A\/(\d+)\z/      then n = $1.to_i;       ->(v) { v / n }
    when /\A(\d+)->(\d+)\z/ then from, to = $1, $2; ->(v) { v.to_s.gsub(from, to).to_i }
    else raise ArgumentError, "Unknown button: [#{button}]"
    end
  end
end

if __FILE__ == $0
  require_relative "../solution_runner"
  SolutionRunner.run(Day5, part1: 4268, part2: 35332647)
end
