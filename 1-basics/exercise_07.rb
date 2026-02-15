#################################################################
# EXERCISE 07
#################################################################

=begin

# Description
Array Chunking

# Goal
- Split an array into chunks of a given size.
- The last chunk may be smaller if there are not enough elements.
- If size <= 0, return an empty array.
- If the array is nil, return an empty array.

=end

#################################################################
# SOLUTION
#################################################################
def chunk_array(array, size)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = chunk_array(nil, 3)
  expected = []
  eq(result, expected)

  result = chunk_array([], 3)
  expected = []
  eq(result, expected)

  result = chunk_array([1, 2, 3, 4, 5], 2)
  expected = [[1, 2], [3, 4], [5]]
  eq(result, expected)

  result = chunk_array([1, 2, 3], 3)
  expected = [[1, 2, 3]]
  eq(result, expected)

  result = chunk_array([1, 2, 3], 4)
  expected = [[1, 2, 3]]
  eq(result, expected)

  result = chunk_array([1, 2, 3], 0)
  expected = []
  eq(result, expected)

end
