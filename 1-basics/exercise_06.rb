#################################################################
# EXERCISE 06
#################################################################

=begin

# Description
Vowel Counter

# Goal
- Return a hash with counts for each vowel (a, e, i, o, u).
- The count is case-insensitive.
- Non-letter characters are ignored.
- If text is nil, treat it as an empty string.

=end

#################################################################
# SOLUTION
#################################################################
def vowel_counts(text)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = vowel_counts(nil)
  expected = { a: 0, e: 0, i: 0, o: 0, u: 0 }
  eq(result, expected)

  result = vowel_counts("")
  expected = { a: 0, e: 0, i: 0, o: 0, u: 0 }
  eq(result, expected)

  result = vowel_counts("Hello World")
  expected = { a: 0, e: 1, i: 0, o: 2, u: 0 }
  eq(result, expected)

  result = vowel_counts("AEIOU aeiou!!!")
  expected = { a: 2, e: 2, i: 2, o: 2, u: 2 }
  eq(result, expected)

end
