#################################################################
# EXERCISE 10
#################################################################

=begin

# Description
Find Missing Number

# Goal
- Given an array of integers from 1..n with one missing, return first missing number.
- The array is not sorted.
- If the array is nil or empty, return nil.
- If no number is missing, return nil.

=end

#################################################################
# SOLUTION
#################################################################
def missing_number(numbers)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = missing_number(nil)
  expected = nil
  eq(result, expected)

  result = missing_number([])
  expected = nil
  eq(result, expected)

  result = missing_number([1, 2, 4, 5])
  expected = 3
  eq(result, expected)

  result = missing_number([2, 3, 1])
  expected = nil
  eq(result, expected)

  result = missing_number([1])
  expected = nil
  eq(result, expected)

end
