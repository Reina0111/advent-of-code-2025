require "benchmark"
require 'optparse'

Dir.glob("*-day/*.rb").each do |file|
  require_relative file
end

READY_SOLUTIONS = [1, 2, 3, 4, 5, 7, 8]
@benchmark_runs = 0
@solutions_to_run = []

def parseOptions
  tests = []
  begin
    OptionParser.new do |opt|
      opt.on('-t', '--test test', 
        "Day of which you want to run solution for") { |o| tests << o.to_i }
      opt.on('-b', '--benchmark benchmark', "Number of runs for benchmark statistics") { |o| @benchmark_runs = o.to_i }
    end.parse!
  rescue OptionParser::InvalidOption => e
    puts e
  end

  tests = READY_SOLUTIONS if tests.count == 0
  @solutions_to_run = tests & READY_SOLUTIONS
end

def main()
  parseOptions
  times = []
  for i in @solutions_to_run
    begin
      part = Object.const_get("Solution#{i}").new()
      
      puts "Solution for day #{i} 1st part: #{part.solution}"
      puts "Solution for day #{i} 2nd part: #{part.solution_part2}"
    rescue NameError
      puts "Solution for day #{i} is not implemented yet"
    end
  end

  if @benchmark_runs > 0
    puts ""
    puts "Time statistics (average in #{@benchmark_runs} runs)"
    for i in @solutions_to_run
      begin       
        time1 = Benchmark.realtime { (1..@benchmark_runs).each { |_| Object.const_get("Solution#{i}").new().solution } } / @benchmark_runs
        time2 = Benchmark.realtime { (1..@benchmark_runs).each { |_| Object.const_get("Solution#{i}").new().solution_part2 } } / @benchmark_runs
        puts "Task #{i}: 1st part #{(time1 * 1000).round(2)}ms, 2nd part #{(time2 * 1000).round(2)}ms, total #{((time1 + time2) * 1000).round(2)}ms"
      rescue NameError
        puts "Solution for day #{i} is not implemented yet"
      end
    end
  end
end

main()