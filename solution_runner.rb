require 'benchmark'

class SolutionRunner
  # Reads input.txt, part_1_sample_input.txt, and part_2_sample_input.txt from
  # the calling file's directory. Part 2 falls back to Part 1's sample.
  def self.run(solution_module, part1: nil, part2: nil, dir: File.dirname(caller_locations(1, 1).first.absolute_path))
    read = ->(name) { path = File.join(dir, name); File.exist?(path) ? File.read(path) : "" }
    sample_input = read.("part_1_sample_input.txt")
    sample_input_part2 = read.("part_2_sample_input.txt")

    new(
      solution_module,
      read.("input.txt"),
      sample_input: sample_input.empty? ? nil : sample_input,
      sample_input_part2: sample_input_part2.empty? ? nil : sample_input_part2,
      expected_part1: part1,
      expected_part2: part2
    ).run
  end

  def initialize(solution_module, input = nil, sample_input: nil, sample_input_part2: nil, expected_part1: nil, expected_part2: nil)
    @solution_module = solution_module
    @input = input
    @sample_input = sample_input
    @sample_input_part2 = sample_input_part2 || sample_input
    @expected_part1 = expected_part1
    @expected_part2 = expected_part2
  end

  def run
    answers = []
    puts "=== #{@solution_module} Solutions ==="
    puts ""

    # run sample verification if provided
    verify_sample

    # run actual input
    if @input && @input != ""
      puts "\n--- Timings ---"

      if @solution_module.respond_to?(:part1)
        result1 = nil
        time1 = Benchmark.measure { result1 = @solution_module.part1(@input) }
        puts "Part 1: #{format_time(time1.real)} (actual input)"
        answers << "Part 1: #{result1}"
      end

      if @solution_module.respond_to?(:part2)
        result2 = nil
        time2 = Benchmark.measure { result2 = @solution_module.part2(@input) }
        puts "Part 2: #{format_time(time2.real)} (actual input)"
        answers << "Part 2: #{result2}"
      end
    end

    unless answers.empty?
      puts "\n--- Answers ---"
      puts answers
    end
    puts ""

  end

  private

  def verify_sample
    if @sample_input && @expected_part1 && @solution_module.respond_to?(:part1)
      result = @solution_module.part1(@sample_input)
      status = result == @expected_part1 ? "✅" : "❌"
      puts "Part 1 sample: #{result} (expected: #{@expected_part1}) #{status}"
    end

    if @sample_input_part2 && @expected_part2 && @solution_module.respond_to?(:part2)
      result = @solution_module.part2(@sample_input_part2)
      status = result == @expected_part2 ? "✅" : "❌"
      puts "Part 2 sample: #{result} (expected: #{@expected_part2}) #{status}"
    end
  end

  def format_time(seconds)
    if seconds < 0.001
      format("%.2fμs", seconds * 1_000_000)
    elsif seconds < 1
      format("%.2fms", seconds * 1_000)
    else
      format("%.2fs", seconds)
    end
  end
end
