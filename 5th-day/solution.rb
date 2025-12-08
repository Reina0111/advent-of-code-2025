require_relative "../lib/helper"
require 'facets'
require 'range_operators'

class Solution5
  include Helper

  FILE_NAME = "5th-day/input.txt"

  def solution()
    lines = read_file(FILE_NAME)
    
    @ranges = []
    @ingredients = []
    read_ingredients = false

    lines.each do |line|
      if line.strip == ""
        read_ingredients = true
      elsif read_ingredients
        @ingredients << line.strip.to_i
      else
        starting, ending = line.strip.split("-").map { |el| el.to_i }
        @ranges << (starting..ending)
      end    
    end
    
    count = 0
    @ingredients.each do |i|
      count += 1 if @ranges.any? { |range| range.include?(i) }
    end

    count
  end

  def solution_part2()
    lines = read_file(FILE_NAME)
    
    @ranges = []

    lines.each do |line|
      if line.strip == ""
        break
      else
        starting, ending = line.strip.split("-").map { |el| el.to_i }
        @ranges << [(starting..ending)]
      end    
    end

    for i in 0..@ranges.length - 1 do
      @ranges[i+1..-1].each do |other_range|
        new_ranges = []
        overlap = false
        # puts "check #{@ranges[i].to_s} with #{other_range.to_s}"
        @ranges[i].each do |small_range|
          if small_range.overlap?(other_range[0])
            # puts "overlap"
            ranges = small_range - other_range[0]
            ranges.map! { |r| r.is_a?(Integer) ? (r..r) : r}
            new_ranges += ranges
            overlap = true
          end
        end
        # puts "new #{new_ranges.to_s}"
        @ranges[i] = new_ranges if overlap == true
        # puts "#{@ranges[i].to_s}"
      end
    end

    # puts "#{@ranges.flatten.sort { |a, b| a.first <=> b.first }}"
    @ranges.flatten.map { |r| r.last - r.first + 1 }.sum
  end
end