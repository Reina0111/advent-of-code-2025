require_relative "../lib/helper"
require 'matrix'

class Solution7
  include Helper

  FILE_NAME = "7th-day/input.txt"
  SPLITTER = "^"

  def move(current_position)
    return if current_position[0] > @max_i || current_position[1] > @max_j
    return if @visited.include?(current_position)

    if @map[*current_position] == SPLITTER
      @splitters << current_position

      move([current_position[0], current_position[1]+1])
      @visited << [current_position[0], current_position[1]+1]
      move([current_position[0], current_position[1]-1])
      @visited << [current_position[0], current_position[1]-1]
    else
      move([current_position[0]+1, current_position[1]])
    end
  end

  def check_splits(position)
    return 1 if position[0] > @max_i || position[1] > @max_j

    if @splitters[position]
      return @splitters[position]
    else
      return check_splits([position[0] + 1, position[1]])
    end
  end

  def solution()
    @map = Matrix[*read_file(FILE_NAME).map { |line| line.strip.split("").map { |el| el } }.select { |line| line.uniq != ["."] }]
    @max_i = @map.row_count - 1
    @max_j = @map.column_count - 1
    @visited = []

    @splitters = []
    start = @map.index("S")

    move(start)
    
    @splitters.uniq.count
  end

  def solution_part2()
    @map = Matrix[*read_file(FILE_NAME).map { |line| line.strip.split("").map { |el| el } }.select { |line| line.uniq != ["."] }]
    @max_i = @map.row_count - 1
    @max_j = @map.column_count - 1

    @splitters = {}
    start = @map.index("S")

    i = @max_i
    while i > start[0]
      @map.row(i).each_with_index do |val, j|
        next if val != SPLITTER

        left = check_splits([i, j - 1])
        right = check_splits([i, j + 1])

        @splitters[[i, j]] = left + right
      end

      i -= 1
    end

    # puts @splitters.to_s
    @splitters[[@map.column(start[1]).to_a.index(SPLITTER), start[1]]]
  end
end