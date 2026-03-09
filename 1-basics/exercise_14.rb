#################################################################
# EXERCISE 14
#################################################################

=begin

# Description
Running Totals

# Goal
- Return an array with running totals.
- Example: [3, 2, 4] => [3, 5, 9]
- If numbers is nil or empty, return [].

=end

#################################################################
# SOLUTION
#################################################################
def running_totals(numbers)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = running_totals(nil)
  expected = []
  eq(result, expected)

  result = running_totals([])
  expected = []
  eq(result, expected)

  result = running_totals([5])
  expected = [5]
  eq(result, expected)

  result = running_totals([3, 2, 4])
  expected = [3, 5, 9]
  eq(result, expected)

  result = running_totals([1, -1, 7, -2])
  expected = [1, 0, 7, 5]
  eq(result, expected)

end
