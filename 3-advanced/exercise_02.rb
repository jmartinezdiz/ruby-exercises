#################################################################
# EXERCISE 02
#################################################################

=begin

# Description
Memoization Module

# Goal
- Create a module `Memoizable` that can be included in any class.
- It should provide a class method `memoize(method_name)`.
- When a method is memoized, its result should be cached based on the arguments passed.
- Subsequent calls with the same arguments should return the cached result without executing the original method.
- It must work for instance methods.
- It must handle methods with parameters correctly.
- Cache should be per-instance (not shared across instances).

=end

#################################################################
# SOLUTION
#################################################################
module Memoizable
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  class Calculator
    include Memoizable

    attr_reader :call_count

    def initialize
      @call_count = 0
    end

    def add(a, b)
      @call_count += 1
      a + b
    end
    memoize :add
  end

  calc = Calculator.new
  eq(calc.call_count, 0)

  result = calc.add(2, 3)
  eq(result, 5)
  eq(calc.call_count, 1)

  result = calc.add(2, 3)
  eq(result, 5)
  eq(calc.call_count, 1)

  result = calc.add(4, 5)
  eq(result, 9)
  eq(calc.call_count, 2)

  calc2 = Calculator.new
  calc2.add(2, 3)
  eq(calc2.call_count, 1)
  eq(calc.call_count, 2)

end
