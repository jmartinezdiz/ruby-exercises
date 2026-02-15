#################################################################
# EXERCISE 10
#################################################################

=begin

# Description
Version Comparator

# Goal
- Implement `compare_versions(v1, v2)` to compare two semantic version strings.
- Version strings consist of numbers separated by dots (e.g., "1.2", "1.10.1").
- Compare segments numerically from left to right.
- Treat missing segments as 0 (e.g., "1.0" is equal to "1.0.0").
- Return `-1` if v1 < v2, `0` if v1 == v2, and `1` if v1 > v2.

=end

#################################################################
# SOLUTION
#################################################################
def compare_versions(v1, v2)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  eq(compare_versions("1.0", "1.0"), 0)
  eq(compare_versions("1.2", "1.2.0"), 0)
  eq(compare_versions("1.0.0.0", "1"), 0)

  eq(compare_versions("1.2", "1.10"), -1)
  eq(compare_versions("1.2.1", "1.2"), 1)
  eq(compare_versions("2.0", "1.9.9"), 1)

  eq(compare_versions("0.1", "1.0"), -1)
  eq(compare_versions("1.0.1", "1.0.10"), -1)

end
