#################################################################
# EXERCISE 01
#################################################################

=begin

# Description
Family Tree Generations

# Goal
- Model a family tree with `Family`.
- Build a tree from a nested hash.
- Root input must contain exactly one key (the top ancestor), otherwise raise.
- Supported child formats when building:
  - `String`: leaf child name.
  - `Array`: multiple children/groups.
  - `Hash`: nested parent => children subtree.
- `search_by_name(name)` should:
  - return `nil` when family is empty or member does not exist.
  - return `{ name:, children:, parent: }` when found.
- `to_hash` should serialize the current tree back to the same nested structure.

=end

#################################################################
# SOLUTION
#################################################################
class Family
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  family = Family.new
  eq(family.search_by_name("Sofia"), nil)
  eq(family.to_hash, {})

  hash = { "Joe" => [{"Anna" => ["Leo", "Nina", {"Sofia" => ["Bernice"]}]}, "Mark"] }
  family = Family.from_hash(hash)
  eq(family.search_by_name("Joe"), { name: "Joe", children: ["Anna", "Mark"], parent: nil })
  eq(family.search_by_name("Sofia"), { name: "Sofia", children: ["Bernice"], parent: "Anna" })
  eq(family.to_hash, hash)

  raises{ Family.from_hash({}) }
  raises{ Family.from_hash({ "Joe" => {}, "Mark" => {} }) }

end
