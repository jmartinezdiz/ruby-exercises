#################################################################
# MAIN CLASS
#################################################################
class TestRunner

  #################################################################
  # CLASS PUBLIC METHODS
  #################################################################
  def self.run(&block)
    runner = TestRunner.new
    runner.instance_eval &block
  rescue StandardError => e
    runner.print_error_result(e)
  else
    runner.print_success_result
  end

  #################################################################
  # CONSTRUCTOR
  #################################################################
  def initialize
    @assertions_count = 0
  end

  #################################################################
  # INSTANCE PUBLIC METHODS
  #################################################################
  def eq(result, expected)
    raise "Expected '#{expected}' got '#{result}'" if result != expected
    @assertions_count += 1
  end

  def raises(&block)
    begin
      block.call
    rescue StandardError
      @assertions_count += 1
    else
      raise "Expected raise but nothing raised."
    end
  end

  def print_success_result
    puts "✅ \e[0;32;40mSuccess #{@assertions_count} assertions.\e[0m"
  end

  def print_error_result(e)
    puts "FAIL: #{e.message}: #{e.backtrace.join("\n   ")}"
    puts "❌ \e[31mTest failed.\e[0m"
  end

end

