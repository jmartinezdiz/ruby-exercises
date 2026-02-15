#################################################################
# EXERCISE 02
#################################################################

=begin

# Description
Select Palindromes

# Goal
- Return words that are palindromes (case-insensitive).
- Return an array of groups.

=end

#################################################################
# SOLUTION
#################################################################
def palindromes(text)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = palindromes("hello radar kayak level world")
  expected = ["radar", "kayak", "level"]
  eq(result, expected)

  result = palindromes("radar")
  expected = ["radar"]
  eq(result, expected)

  result = palindromes("hello")
  expected = []
  eq(result, expected)

  result = palindromes("")
  expected = []
  eq(result, expected)

end
