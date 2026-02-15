#################################################################
# EXERCISE 09
#################################################################

=begin

# Description
Count Words by Length

# Goal
- Return a hash mapping word length to count.
- Words are sequences of letters a-z (case-insensitive).
- Ignore non-letter characters.
- If text is nil or empty, return an empty hash.

=end

#################################################################
# SOLUTION
#################################################################
def count_by_length(text)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = count_by_length(nil)
  expected = {}
  eq(result, expected)

  result = count_by_length("")
  expected = {}
  eq(result, expected)

  result = count_by_length("Hello world")
  expected = { 5 => 2 }
  eq(result, expected)

  result = count_by_length("One, two, three!")
  expected = { 3 => 2, 5 => 1 }
  eq(result, expected)

  result = count_by_length("A bb ccc dddd")
  expected = { 1 => 1, 2 => 1, 3 => 1, 4 => 1 }
  eq(result, expected)

end
