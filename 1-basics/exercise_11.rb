#################################################################
# EXERCISE 11
#################################################################

=begin

# Description
Matrix Main Diagonal Sum

# Goal
- Return the sum of the main diagonal of a square matrix.
- If matrix is nil or empty, return 0.
- If any row is missing the diagonal index, ignore that row.

=end

#################################################################
# SOLUTION
#################################################################
def diagonal_sum(matrix)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = diagonal_sum(nil)
  expected = 0
  eq(result, expected)

  result = diagonal_sum([])
  expected = 0
  eq(result, expected)

  result = diagonal_sum([[5]])
  expected = 5
  eq(result, expected)

  result = diagonal_sum([[1, 2], [3, 4]])
  expected = 5
  eq(result, expected)

  result = diagonal_sum([[2, 0, 1], [7, 3, 9], [4, 8, 6]])
  expected = 11
  eq(result, expected)

end
