#################################################################
# EXERCISE 17
#################################################################

=begin

# Description
Parse Dot-Notation Settings

# Goal
- Receive an array of strings in the form "a.b.c=value".
- Build a nested hash from dot-separated keys.
- Trim spaces around keys and values.
- Ignore invalid lines (no '=', or empty key after trim).
- If a later line conflicts with an existing structure, the later line wins.
- Return {} if lines is nil or empty.

=end

#################################################################
# SOLUTION
#################################################################
def parse_settings(lines)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = parse_settings(nil)
  expected = {}
  eq(result, expected)

  result = parse_settings([])
  expected = {}
  eq(result, expected)

  lines = [
    "user.name= Ana ",
    "user.age=30",
    "db.host=localhost",
    "db.port=5432",
    "feature=true"
  ]
  result = parse_settings(lines)
  expected = {
    "user" => { "name" => "Ana", "age" => "30" },
    "db" => { "host" => "localhost", "port" => "5432" },
    "feature" => "true"
  }
  eq(result, expected)

  lines = ["a.b=1", "a=2"]
  result = parse_settings(lines)
  expected = { "a" => "2" }
  eq(result, expected)

  lines = ["a=1", "a.b=2"]
  result = parse_settings(lines)
  expected = { "a" => { "b" => "2" } }
  eq(result, expected)

  lines = ["=x", "  =y", "good=ok", "bad line", "ok="]
  result = parse_settings(lines)
  expected = { "good" => "ok", "ok" => "" }
  eq(result, expected)

end
