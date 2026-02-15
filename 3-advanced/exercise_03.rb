#################################################################
# EXERCISE 03
#################################################################

=begin

# Description
Method Tracer Proxy

# Goal
- Implement a `MethodTracer` class that wraps any object.
- Intercept all public method calls to the wrapped object.
- For each call, record the method name, arguments, and the returned result.
- `history`: Returns an array of hashes `{ name: ..., args: ..., result: ... }` in order of execution.
- The proxy must behave like the original object (return values, side effects).
- It should handle standard methods like `to_s` if possible, but focus on custom methods.

=end

#################################################################
# SOLUTION
#################################################################
class MethodTracer
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  class User
    def initialize(name)
      @name = name
    end

    def greet(greeting)
      "#{greeting}, #{@name}"
    end

    def add(a, b)
      a + b
    end
  end

  user = User.new("Alice")
  tracer = MethodTracer.new(user)

  eq(tracer.greet("Hello"), "Hello, Alice")
  eq(tracer.add(2, 3), 5)

  history = tracer.history
  eq(history.size, 2)

  first = history[0]
  eq(first[:name], :greet)
  eq(first[:args], ["Hello"])
  eq(first[:result], "Hello, Alice")

  second = history[1]
  eq(second[:name], :add)
  eq(second[:args], [2, 3])
  eq(second[:result], 5)

end
