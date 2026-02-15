#################################################################
# EXERCISE 02
#################################################################

=begin

# Description
Merge Intervals By Label

# Goal
- Given intervals as strings, merge overlapping intervals per label.
- Each interval string has format `"label,start,end"`.
- `start` and `end` come as strings and should be treated as numbers.
- Return a hash where keys are labels and values are merged interval lists.
- For each label, intervals should be sorted by start and merged if they overlap.
- If input is empty, return an empty hash.

=end

#################################################################
# SOLUTION
#################################################################
def merge_intervals_by_label(intervals)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = merge_intervals_by_label([])
  expected = {}
  eq(result, expected)

  result = merge_intervals_by_label(["A,1,3"])
  expected = { "A" => [[1, 3]] }
  eq(result, expected)

  result = merge_intervals_by_label(["A,1,3", "A,2,6", "B,5,7", "B,6,8"])
  expected = { "A" => [[1, 6]], "B" => [[5, 8]] }
  eq(result, expected)

  result = merge_intervals_by_label(["A,5,7", "A,1,2", "A,2,4", "B,10,12", "B,13,15"])
  expected = { "A" => [[1, 4], [5, 7]], "B" => [[10, 12], [13, 15]] }
  eq(result, expected)

end
