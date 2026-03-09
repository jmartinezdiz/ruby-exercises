#################################################################
# EXERCISE 13
#################################################################

=begin

# Description
Merge and Aggregate Data

# Goal
- Combine multiple data structures to create an aggregated result.
- Given an array of users (hashes with :id, :name) and an array of orders (hashes with :user_id, :amount), return an array of user summaries.
- The summary should be a hash with :id, :name, and :total_spent.
- Return the list sorted by :total_spent in descending order.
- If a user has no orders, their :total_spent should be 0.

=end

#################################################################
# SOLUTION
#################################################################
def aggregate_user_orders(users, orders)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  users = [
    {id: 1, name: "Alice"},
    {id: 2, name: "Bob"},
    {id: 3, name: "Charlie"}
  ]
  orders = [
    {user_id: 1, amount: 50},
    {user_id: 2, amount: 20},
    {user_id: 1, amount: 30},
    {user_id: 3, amount: 150}
  ]
  result = aggregate_user_orders(users, orders)
  expected = [
    {id: 3, name: "Charlie", total_spent: 150},
    {id: 1, name: "Alice", total_spent: 80},
    {id: 2, name: "Bob", total_spent: 20}
  ]
  eq(result, expected)

  users2 = [{id: 1, name: "Dave"}]
  orders2 = []
  result = aggregate_user_orders(users2, orders2)
  expected = [{id: 1, name: "Dave", total_spent: 0}]
  eq(result, expected)

  result = aggregate_user_orders([], [])
  expected = []
  eq(result, expected)

end
