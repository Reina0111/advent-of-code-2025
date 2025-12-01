require_relative "../lib/helper"

class Solution1
  include Helper

  FILE_NAME = "1st-day/input.txt"

  def turn(status, direction, amount)
    change = 0
    zeros = 0
    if direction > 0
      change = (status + amount)
      zeros = change / 100
    else
      change = (status - amount)
      zeros = (-change / 100) + (status == 0 ? 0 : 1) if change <= 0
    end
    
    return [change % 100, zeros]
  end

  def solution()
    lines = read_file(FILE_NAME)

    status = 50
    zeros = 0
    lines.each do |line|
      direction, amount = line[0] == "L" ? -1 : 1, line[1..-1].to_i

      status, _step_zeros = turn(status, direction, amount)
      zeros += 1 if status == 0
    end
    
    zeros
  end

  def solution_part2()
    lines = read_file(FILE_NAME)

    status = 50
    zeros = 0
    lines.each do |line|
      direction, amount = line[0] == "L" ? -1 : 1, line[1..-1].to_i

      status, step_zeros = turn(status, direction, amount)
      zeros += step_zeros
    end
    
    zeros
  end
end
