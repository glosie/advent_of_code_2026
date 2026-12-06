module Day6
  extend self

  def part1(input)
    Grid.new(input).center_id
  end

  def part2(input, anchors: { 1 => [47, 30], 2 => [29, 59], 3 => [56, 35] }, light_id: 2026)
    Grid.new(input).orient(anchors).fetch(light_id)
  end

  class Grid
    ORIENTATIONS = [
      ->(x, y) { [x, y] },  ->(x, y) { [x, -y] },
      ->(x, y) { [-x, y] }, ->(x, y) { [-x, -y] },
      ->(x, y) { [y, x] },  ->(x, y) { [y, -x] },
      ->(x, y) { [-y, x] }, ->(x, y) { [-y, -x] },
    ].freeze

    def initialize(input)
      @graph = parse_input(input)
      @coordinates = build_coordinates
    end

    def center_id
      mid = Integer.sqrt(@coordinates.size) / 2
      @coordinates.key([mid, mid])
    end

    def orient(anchors)
      ORIENTATIONS.each do |transform|
        offsets = anchors.map do |id, (anchor_x, anchor_y)|
          x, y = transform.call(*@coordinates.fetch(id))
          [anchor_x - x, anchor_y - y]
        end.uniq

        next unless offsets.one?

        dx, dy = offsets.first
        return @coordinates.transform_values do |x, y|
          tx, ty = transform.call(x, y)
          [tx + dx, ty + dy]
        end
      end

      fail "No matching orientation"
    end

    private

    def build_coordinates
      origin, *other_corners = @graph.filter_map { |id, neighbors| id if neighbors.size == 2 }
      from_origin = distances_from(origin)
      adjacent = other_corners.min_by { |corner| from_origin.fetch(corner) }
      from_adjacent = distances_from(adjacent)

      side = from_origin.fetch(adjacent)

      from_origin.to_h do |id, distance|
        x = (distance - from_adjacent.fetch(id) + side) / 2
        [id, [x, distance - x]]
      end
    end

    def distances_from(start)
      distances = { start => 0 }
      queue = [start]

      until queue.empty?
        id = queue.shift

        @graph.fetch(id).each do |neighbor|
          next if distances.key?(neighbor)

          distances[neighbor] = distances[id] + 1
          queue << neighbor
        end
      end

      distances
    end

    def parse_input(input)
      graph = Hash.new { |hash, id| hash[id] = Set.new }

      input.each_line do |line|
        id, *neighbors = line.scan(/\d+/).map(&:to_i)
        next unless id

        neighbors.each do |neighbor|
          graph[id] << neighbor
          graph[neighbor] << id
        end
      end

      graph
    end
  end
end

if __FILE__ == $0
  require_relative "../solution_runner"
  SolutionRunner.run(Day6, part1: 6, part2: nil)
end
