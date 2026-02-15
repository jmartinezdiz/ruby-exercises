#################################################################
# EXERCISE 05
#################################################################

=begin

# Description
Mini SQL Aggregator

# Goal
- Given an array of row hashes, compute aggregates by group.
- Input:
  - `rows`: array of hashes
  - `group_key`: string key to group
  - `aggregates`: hash of output_key => [op, field]
- Supported ops: "count", "sum", "avg", "min", "max"
- Missing group_by key should group under nil.
- Missing field for sum/avg/min/max should be ignored for that row.
- Return array of hashes sorted by group key asc (nil first).
- If rows is nil, return [].

=end

#################################################################
# SOLUTION
#################################################################
def aggregate_rows(rows, group_key, aggregates)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = aggregate_rows(nil, "team", { "count" => ["count", "id"] })
  expected = []
  eq(result, expected)

  rows = [
    { "team" => "A", "score" => 10 },
    { "team" => "A", "score" => 5 },
    { "team" => "B", "score" => 7 },
    { "team" => nil, "score" => 3 }
  ]

  result = aggregate_rows(rows, "team", {
    "count" => ["count", "score"],
    "sum" => ["sum", "score"],
    "avg" => ["avg", "score"],
    "min" => ["min", "score"],
    "max" => ["max", "score"]
  })

  expected = [
    { "team" => nil, "count" => 1, "sum" => 3, "avg" => 3.0, "min" => 3, "max" => 3 },
    { "team" => "A", "count" => 2, "sum" => 15, "avg" => 7.5, "min" => 5, "max" => 10 },
    { "team" => "B", "count" => 1, "sum" => 7, "avg" => 7.0, "min" => 7, "max" => 7 }
  ]
  eq(result, expected)

end
