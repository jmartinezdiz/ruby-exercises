#################################################################
# EXERCISE 16
#################################################################

=begin

# Description
Compress String with Character Counts

# Goal
- Given a string, compress it using the counts of repeated characters.
- For example, "aabcccccaaa" becomes "a2b1c5a3".
- If the compressed string is not smaller than the original, return the original string.
- Only compress consecutive repeated characters.

=end

#################################################################
# SOLUTION
#################################################################
def compress_string(text)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = compress_string("aabcccccaaa")
  expected = "a2b1c5a3"
  eq(result, expected)

  result = compress_string("abcdef")
  expected = "abcdef"
  eq(result, expected)

  result = compress_string("aabbcc")
  expected = "aabbcc"
  eq(result, expected)

  result = compress_string("aaabbbccc")
  expected = "a3b3c3"
  eq(result, expected)

  result = compress_string("")
  expected = ""
  eq(result, expected)

  result = compress_string("a")
  expected = "a"
  eq(result, expected)

end
