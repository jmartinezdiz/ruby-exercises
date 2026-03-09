#################################################################
# EXERCISE 12
#################################################################

=begin

# Description
Transpose a Matrix

# Goal
- Return the transpose of a matrix.
- If matrix is nil or empty, return [].
- Assume all rows have the same length.

=end

#################################################################
# SOLUTION
#################################################################
def transpose_matrix(matrix)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = transpose_matrix(nil)
  expected = []
  eq(result, expected)

  result = transpose_matrix([])
  expected = []
  eq(result, expected)

  result = transpose_matrix([[1, 2, 3]])
  expected = [[1], [2], [3]]
  eq(result, expected)

  result = transpose_matrix([[1, 2], [3, 4], [5, 6]])
  expected = [[1, 3, 5], [2, 4, 6]]
  eq(result, expected)

  result = transpose_matrix([["a", "b"], ["c", "d"]])
  expected = [["a", "c"], ["b", "d"]]
  eq(result, expected)

end
