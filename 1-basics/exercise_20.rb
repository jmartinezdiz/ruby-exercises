#################################################################
# EXERCISE 20
#################################################################

=begin

# Description
Set Matrix Zeros

# Goal
- Given an m x n matrix, if an element is 0, set its entire row and column to 0.
- You must modify the matrix in-place.
- Return the modified matrix.

=end

#################################################################
# SOLUTION
#################################################################
def set_matrix_zeros(matrix)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  matrix1 = [
    [1, 1, 1],
    [1, 0, 1],
    [1, 1, 1]
  ]
  set_matrix_zeros(matrix1)
  expected = [
    [1, 0, 1],
    [0, 0, 0],
    [1, 0, 1]
  ]
  eq(matrix1, expected)

  matrix2 = [
    [0, 1, 2, 0],
    [3, 4, 5, 2],
    [1, 3, 1, 5]
  ]
  set_matrix_zeros(matrix2)
  expected = [
    [0, 0, 0, 0],
    [0, 4, 5, 0],
    [0, 3, 1, 0]
  ]
  eq(matrix2, expected)

  matrix3 = [[1, 2, 3], [4, 5, 6]]
  set_matrix_zeros(matrix3)
  expected = [[1, 2, 3], [4, 5, 6]]
  eq(matrix3, expected)

end
