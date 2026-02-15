#################################################################
# EXERCISE 04
#################################################################

=begin

# Description
Fibonacci Sequence

# Goal
- Return a list with the first n Fibonacci numbers.
- The sequence starts with 0, 1.
- If n <= 0, return an empty array.
- If n == 1, return [0].
- If n > 1, each number is the sum of the two preceding ones.

# Example secuence
- 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144

=end

#################################################################
# SOLUTION
#################################################################
def fibonacci(n)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = fibonacci(0)
  expected = []
  eq(result, expected)

  result = fibonacci(1)
  expected = [0]
  eq(result, expected)

  result = fibonacci(2)
  expected = [0, 1]
  eq(result, expected)

  result = fibonacci(5)
  expected = [0, 1, 1, 2, 3]
  eq(result, expected)

  result = fibonacci(-3)
  expected = []
  eq(result, expected)

end
