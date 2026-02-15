#################################################################
# EXERCISE 01
#################################################################

=begin

# Description
Top-K Word Frequencies

# Goal
- Retrieve count word frequencies on string, ignoring punctuation . , ; : ! ?
- Return k words by frequency desc, then word asc.
- If k is greater than the number of distinct words, return all.

=end

#################################################################
# SOLUTION
#################################################################
def top_k_frequencies(text, k)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = top_k_frequencies("hello, hello world!", 1)
  expected = [["hello", 2]]
  eq(result, expected)

  result = top_k_frequencies("hello, hello world!", 2)
  expected = [["hello", 2], ["world", 1]]
  eq(result, expected)

  result = top_k_frequencies("hello, hello world!", 3)
  expected = [["hello", 2], ["world", 1]]
  eq(result, expected)

  result = top_k_frequencies("hello, hello world!", -1)
  expected = [["hello", 2], ["world", 1]]
  eq(result, expected)


  result = top_k_frequencies("", 1)
  expected = []
  eq(result, expected)

end
