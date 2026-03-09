#################################################################
# EXERCISE 15
#################################################################

=begin

# Description
Group Words by Initial

# Goal
- Group words by first letter (case-insensitive) in a hash.
- Keep original word casing in grouped arrays.
- Ignore empty words.
- If words is nil or empty, return {}.

=end

#################################################################
# SOLUTION
#################################################################
def group_by_initial(words)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = group_by_initial(nil)
  expected = {}
  eq(result, expected)

  result = group_by_initial([])
  expected = {}
  eq(result, expected)

  result = group_by_initial(["", " ", "apple"])
  expected = { "a" => ["apple"] }
  eq(result, expected)

  result = group_by_initial(["Apple", "ant", "Boat", "banana", "car"])
  expected = {
    "a" => ["Apple", "ant"],
    "b" => ["Boat", "banana"],
    "c" => ["car"]
  }
  eq(result, expected)

end
