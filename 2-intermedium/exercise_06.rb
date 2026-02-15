#################################################################
# EXERCISE 06
#################################################################

=begin

# Description
Chunk By Key (Blocks)

# Goal
- Group consecutive elements by the key returned from a block.
- Return an array of chunks (arrays).
- If array is nil or empty, return [].
- If no block is given, raise an error.

=end

#################################################################
# SOLUTION
#################################################################
def chunk_by(array, &block)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  raises { chunk_by([1, 2, 3]) }

  result = chunk_by(nil) { |x| x }
  expected = []
  eq(result, expected)

  result = chunk_by([1, 1, 2, 2, 1]) { |x| x }
  expected = [[1, 1], [2, 2], [1]]
  eq(result, expected)

  result = chunk_by(["a", "A", "b"]) { |x| x.downcase }
  expected = [["a", "A"], ["b"]]
  eq(result, expected)

  result = chunk_by([1, 2, 3]) { |x| x % 2 }
  expected = [[1], [2], [3]]
  eq(result, expected)

end
