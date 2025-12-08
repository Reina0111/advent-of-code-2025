require_relative "../lib/helper"

class Solution8
  include Helper

  FILE_NAME = "8th-day/input.txt"
  CONNECTIONS = 1000

  def distance(p1, p2)
    Math.sqrt((p1[0] - p2[0])**2 + (p1[1] - p2[1])**2 + (p1[2] - p2[2])**2)
  end

  def solution()
    lines = read_file(FILE_NAME)

    @points = []

    lines.each do |line|
      @points << line.strip.split(",").map { |coord| coord.to_i }
    end
    
    @distances = []

    @points.each_with_index do |point, i|
      @points[i+1..-1].each_with_index do |other_point, j|
        @distances << [[i, i+j+1], distance(point, other_point)]
      end
    end

    @distances = @distances.sort_by { |k, v| v }
    @connections = []

    @distances[0..CONNECTIONS-1].each do |points, _distance|
      p1, p2 = points
      index_p1 = @connections.index { |c| c.include?(p1) }
      index_p2 = @connections.index { |c| c.include?(p2) }

      if index_p1 != nil && index_p2 != nil
        if index_p1 != index_p2
          # puts "#{index_p1} #{index_p2}"
          @connections[index_p1] += @connections[index_p2]
          @connections.delete_at(index_p2)
        end
      elsif index_p1 != nil && index_p2 == nil
        @connections[index_p1] << p2
      elsif index_p1 == nil && index_p2 != nil
        @connections[index_p2] << p1
      else
        @connections << [p1, p2].sort
      end
    end

    @connections = @connections.sort_by { |c| -c.length }

    @connections[0..2].map { |c| c.length }.inject(:*)
  end

  def solution_part2()
    lines = read_file(FILE_NAME)

    @points = []

    lines.each do |line|
      @points << line.strip.split(",").map { |coord| coord.to_i }
    end
    
    @distances = []

    @points.each_with_index do |point, i|
      @points[i+1..-1].each_with_index do |other_point, j|
        @distances << [[i, i+j+1], distance(point, other_point)]
      end
    end

    @distances = @distances.sort_by { |k, v| v }
    @connections = (0..@points.count - 1).to_a.map { |el| [el] }

    last_pair = []
    @distances.each do |points, _distance|
      p1, p2 = points
      index_p1 = @connections.index { |c| c.include?(p1) }
      index_p2 = @connections.index { |c| c.include?(p2) }

      if index_p1 != index_p2
        @connections[index_p1] += @connections[index_p2]
        @connections.delete_at(index_p2)
      end

      if @connections.length == 1
        last_pair = [p1, p2]
        break
      end
    end

    @points[last_pair[0]][0] * @points[last_pair[1]][0]
  end
end