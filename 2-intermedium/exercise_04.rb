#################################################################
# EXERCISE 04
#################################################################

=begin

# Description
LRU Cache

# Goal
- Implement an LRU cache with a fixed capacity.
- `get(key)` returns the value or nil if not found, and marks key as most recent.
- `set(key, value)` inserts or updates a key and marks it as most recent.
- If capacity is exceeded, evict the least recently used key.
- `keys` returns an array of keys from most recent to least recent.
- If capacity <= 0, raise an error.

=end

#################################################################
# SOLUTION
#################################################################
class LRUCache
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  raises { LRUCache.new(0) }

  cache = LRUCache.new(2)
  eq(cache.get("a"), nil)

  cache.set("a", 1)
  cache.set("b", 2)
  eq(cache.keys, ["b", "a"])

  eq(cache.get("a"), 1)
  eq(cache.keys, ["a", "b"])

  cache.set("c", 3)
  eq(cache.get("b"), nil)
  eq(cache.keys, ["c", "a"])

  cache.set("a", 10)
  eq(cache.keys, ["a", "c"])

end
