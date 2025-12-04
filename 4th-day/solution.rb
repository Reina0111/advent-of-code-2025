require_relative "../lib/helper"
require 'matrix'

class Solution4
  include Helper

  FILE_NAME = "4th-day/input.txt"
  ROLL = "@"

  def adjacent_rolls(i, j)
    adjacent = 0
    Helper::ALL_DIRECTIONS.each do |change_i, change_j|
      new_i = i + change_i
      new_j = j + change_j

      next if new_i < 0 || new_i > @max_i || new_j < 0 || new_j > @max_j

      # puts "test #{new_i} #{new_j} #{@department[new_i, new_j]}"
      adjacent += 1 if @department[new_i, new_j] == ROLL
    end

    # puts "#{i} #{j} #{adjacent}"
    adjacent
  end

  def solution()
    @department = Matrix[*read_file(FILE_NAME).map { |line| line.strip.split("").map { |el| el } }]
    @max_i = @department.row_count - 1
    @max_j = @department.column_count - 1

    sum = 0
    i = 0
    j = 0

    while i <= @max_i
      while j <= @max_j
        sum += 1 if @department[i, j] == ROLL && adjacent_rolls(i, j) < 4
        j += 1
      end

      i += 1
      j = 0
    end
    
    sum
  end

  def solution_part2()
    @department = Matrix[*read_file(FILE_NAME).map { |line| line.strip.split("").map { |el| el } }]
    @max_i = @department.row_count - 1
    @max_j = @department.column_count - 1
    removed = []

    sum = 0
    part_sum = 0
    i = 0
    j = 0

    # first removal
    while i <= @max_i
      while j <= @max_j
        if @department[i, j] == ROLL && adjacent_rolls(i, j) < 4
          part_sum += 1
          removed << [i, j]
        end
        j += 1
      end

      i += 1
      j = 0
    end

    while part_sum > 0
      # puts "part sum #{part_sum}"
      sum += part_sum
      part_sum = 0

      to_check = removed.map do |i, j|
        Helper::ALL_DIRECTIONS.map { |c_i, c_j| [i + c_i, j + c_j] }
      end.flatten(1).uniq.select { |i, j| i >= 0 && i <= @max_i && j >= 0 && j <= @max_j }

      removed.map { |i, j| @department[i, j] = "." }
      removed = []

      to_check.each do |i, j|
        if @department[i, j] == ROLL && adjacent_rolls(i, j) < 4
          part_sum += 1
          removed << [i, j]
        end
      end
    end

    sum
  end
end
