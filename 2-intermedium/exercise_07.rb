#################################################################
# EXERCISE 07
#################################################################

=begin

# Description
Simplify Unix Path

# Goal
- Normalize an absolute Unix-like path.
- Handle ".", "..", and repeated slashes.
- Always return a path starting with "/".
- If input is nil or empty, return "/".

=end

#################################################################
# SOLUTION
#################################################################
def simplify_path(path)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = simplify_path(nil)
  expected = "/"
  eq(result, expected)

  result = simplify_path("")
  expected = "/"
  eq(result, expected)

  result = simplify_path("/home/")
  expected = "/home"
  eq(result, expected)

  result = simplify_path("/a/./b/../../c/")
  expected = "/c"
  eq(result, expected)

  result = simplify_path("/a//b////c/d//././/..")
  expected = "/a/b/c"
  eq(result, expected)

end
