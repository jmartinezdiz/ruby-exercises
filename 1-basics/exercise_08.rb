#################################################################
# EXERCISE 08
#################################################################

=begin

# Description
Second Largest (Distinct)

# Goal
- Return the second largest distinct number in the array.
- If there are fewer than 2 distinct numbers, return nil.
- If the array is nil or empty, return nil.

=end

#################################################################
# SOLUTION
#################################################################
def second_largest(numbers)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = second_largest(nil)
  expected = nil
  eq(result, expected)

  result = second_largest([])
  expected = nil
  eq(result, expected)

  result = second_largest([1])
  expected = nil
  eq(result, expected)

  result = second_largest([2, 2])
  expected = nil
  eq(result, expected)

  result = second_largest([5, 1, 5, 2])
  expected = 2
  eq(result, expected)

  result = second_largest([-1, -5, -3])
  expected = -3
  eq(result, expected)

end
