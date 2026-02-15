#################################################################
# EXERCISE 03
#################################################################

=begin

# Description
Balanced Brackets With Error Position

# Goal
- Given a string that may contain `()`, `[]`, `{}`, check if it is balanced.
- If all brackets are balanced and properly nested, return `"Balanced"`.
- If not balanced, return `"Error at N"` where `N` is the 1-based index of the first error.
- If there is no closing mismatch but brackets remain open, report the index of the latest unmatched opener.
- If input is nil, return `"Balanced"`.

=end

#################################################################
# SOLUTION
#################################################################
def balanced_brackets_status(text)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = balanced_brackets_status(nil)
  expected = "Balanced"
  eq(result, expected)

  result = balanced_brackets_status("{[()]}")
  expected = "Balanced"
  eq(result, expected)

  result = balanced_brackets_status("{[(])}")
  expected = "Error at 4"
  eq(result, expected)

  result = balanced_brackets_status("(()")
  expected = "Error at 2"
  eq(result, expected)

  result = balanced_brackets_status("())")
  expected = "Error at 3"
  eq(result, expected)

end
