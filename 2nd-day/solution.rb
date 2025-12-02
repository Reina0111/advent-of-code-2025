require_relative "../lib/helper"

class Solution2
  include Helper

  FILE_NAME = "2nd-day/input.txt"

  def fix_start_even(start)
    result = start.to_s
    length = result.length

    if length % 2 != 0
      result = ("1" + "0" * (length / 2)) * 2
    else
      result = result[0..(length/2 - 1)] * 2
      if result.to_i < start
        result = (result[0..(length/2 - 1)].to_i + 1).to_s * 2
      end
    end

    result.to_i
  end

  def count_bad_ids_even(start, ending)
    bad_ids = []

    # puts "start #{start}, ending #{ending}"
    # we are getting closest bad_id from start
    current = fix_start_even(start)

    while current <= ending
      # puts "current #{current}"
      # here length % 2 is always equal to 0
      word = current.to_s
      first_half = word[0..((word.length / 2) - 1)]
      bad_ids << current if first_half == word[(word.length / 2)..-1]

      current = ((first_half.to_i + 1).to_s * 2).to_i
    end

    bad_ids
  end

  def fix_start_odd(start)
    result = start.to_s
    length = result.length

    if length % 2 == 0
      # closest odd number
      result = "1" + "0" * length
    end

    result.to_i
  end

  def count_bad_ids_odd(start, ending)
    bad_ids = []

   # puts "start #{start}, ending #{ending}"
    possible_lenghts = (1..(ending.to_s.length / 2))
   # puts "#{possible_lenghts.to_s}"

    for len in possible_lenghts do
      current = start
      while current <= ending
       # puts "current #{current} len #{len}"
        word = current.to_s
        parts = word.chars.each_slice(len).map(&:join)

        if parts[-1].length == len && parts.size > 1
          new_current = (parts[0] * parts.size).to_i
          if new_current >= current && new_current <= ending
            current = new_current 
            parts = [parts[0]] * parts.size
          end
          # equal length parts
          if parts.uniq.size == 1
            bad_ids << current
          end

          if (parts[0].to_i + 1) / 10 == parts[0].to_i / 10
            # puts "jump from #{current} to #{((parts[0].to_i + 1).to_s * parts.size).to_i}"
            current = ((parts[0].to_i + 1).to_s * parts.size).to_i
          else
            current += 1
          end
        else
          # not equal length parts
          current = ("1" + "0" * word.length).to_i
        end
      end
    end

    bad_ids.uniq
  end

  def solution()
    lines = read_file(FILE_NAME)

    ranges = []

    lines.each do |line|
      line.split(",").each do |range|
        next if !range.include?("-")
        ranges << range.split("-").map { |position| position.to_i }
      end
    end

    ids = []

    ranges.each do |range|
      ids += count_bad_ids_even(range[0], range[1])
      # puts ids
    end
    
    ids.sum
  end

  def solution_part2()
    lines = read_file(FILE_NAME)

    ranges = []

    lines.each do |line|
      line.split(",").each do |range|
        next if !range.include?("-")
        ranges << range.split("-").map { |position| position.to_i }
      end
    end

    ids = []

    # ranges.each do |range|
    #   ids += count_bad_ids_even(range[0], range[1])
    #   # puts ids.count
    # end

    ranges.each do |range|
      ids += count_bad_ids_odd(range[0], range[1])
      # puts ids.count
    end
    
    # puts "#{ids.uniq.to_s}"
    ids.uniq.sum
  end
end

# 41662374059