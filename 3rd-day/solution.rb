require_relative "../lib/helper"

class Solution3
  include Helper

  FILE_NAME = "3rd-day/input.txt"

  def get_joltage(line)
    list = line.strip.chars.map { |i| i.to_i }

    result = list.max
    index = list.index(result)

    second = list[index+1..-1]

    if second.size > 0
      result = result * 10 + second.max
    else
      result = list[0..index-1].max * 10 + result
    end

    result
  end

  def get_joltage_improved(line, lenght)
    list = line.strip.chars.map { |i| i.to_i }
    list_len = list.size

    result = 0
    previous_index = -1

    while lenght > 0
      # puts "#{list[previous_index+1..list_len-lenght].to_s}"
      # puts "#{10 ** (lenght-1)}"
      number = list[previous_index+1..list_len-lenght].max
      result += number * (10 ** (lenght - 1))
      # puts result

      previous_index = previous_index + 1 + list[previous_index+1..list_len-lenght].index(number)
      lenght -= 1
    end

    result
  end

  def solution()
    lines = read_file(FILE_NAME)

    sum = 0
    lines.each do |line|
      res = get_joltage_improved(line, 2)
      # puts "res #{res}"
      sum += res
    end
    
    sum
  end

  def solution_part2()
    lines = read_file(FILE_NAME)

    sum = 0
    lines.each do |line|
      res = get_joltage_improved(line, 12)
      # puts "res #{res}"
      sum += res
    end
    
    sum
  end
end
