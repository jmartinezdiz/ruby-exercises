#################################################################
# EXERCISE 08
#################################################################

=begin

# Description
Deep Merge Hashes

# Goal
- Implement a method `deep_merge(hash1, hash2)`.
- Merge `hash2` into `hash1` recursively.
- If a key exists in both and both values are hashes, merge them.
- If a key exists in both and at least one is not a hash, `hash2`'s value overwrites `hash1`'s.
- Return a new hash (do not modify inputs).

=end

#################################################################
# SOLUTION
#################################################################
def deep_merge(hash1, hash2)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  h1 = { "a" => 100, "b" => 200 }
  h2 = { "b" => 254, "c" => 300 }
  result = deep_merge(h1, h2)
  expected = { "a" => 100, "b" => 254, "c" => 300 }
  eq(result, expected)

  h1 = { "a" => { "x" => 1, "y" => 2 } }
  h2 = { "a" => { "y" => 3, "z" => 4 } }
  result = deep_merge(h1, h2)
  expected = { "a" => { "x" => 1, "y" => 3, "z" => 4 } }
  eq(result, expected)

  h1 = { "a" => { "x" => 1 } }
  h2 = { "a" => "override" }
  result = deep_merge(h1, h2)
  expected = { "a" => "override" }
  eq(result, expected)

  result = deep_merge({}, { "a" => 1 })
  expected = { "a" => 1 }
  eq(result, expected)

end
