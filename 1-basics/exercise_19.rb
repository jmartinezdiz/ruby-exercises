#################################################################
# EXERCISE 19
#################################################################

=begin

# Description
Coin Change Problem

# Goal
- You are given an array of coin denominations and a target amount.
- Return the minimum number of coins needed to make up that amount.
- If that amount cannot be made up by any combination of the coins, return -1.
- You may assume that you have an infinite number of each kind of coin.

=end

#################################################################
# SOLUTION
#################################################################
def coin_change(coins, amount)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = coin_change([1, 2, 5], 11)
  expected = 3
  eq(result, expected)

  result = coin_change([2], 3)
  expected = -1
  eq(result, expected)

  result = coin_change([1], 0)
  expected = 0
  eq(result, expected)

  result = coin_change([1, 5, 10, 25], 63)
  expected = 6
  eq(result, expected)

  result = coin_change([2, 5, 10, 1], 27)
  expected = 4
  eq(result, expected)

end
