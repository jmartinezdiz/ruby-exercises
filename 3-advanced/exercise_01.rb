#################################################################
# EXERCISE 01
#################################################################

=begin

# Description
Event Manager

# Goal
- Implement a simple `EventManager` class.
- `subscribe(event_name, &block)`: Registers a callback block for the given event name.
  - Returns a unique listener ID (can be any unique identifier).
- `unsubscribe(listener_id)`: Removes the listener associated with the ID.
  - Returns `true` if a listener was found and removed, `false` otherwise.
- `emit(event_name, *args)`: Triggers all callbacks associated with the event name.
  - Callbacks should receive `*args`.
  - Callbacks should be executed in the order of subscription.

=end

#################################################################
# SOLUTION
#################################################################
class EventManager
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  em = EventManager.new
  log = []

  id1 = em.subscribe("greet") { |name| log << "Hello #{name}" }
  em.emit("greet", "World")
  eq(log, ["Hello World"])

  log = []
  id2 = em.subscribe("greet") { |name| log << "Hola #{name}" }
  em.emit("greet", "Ruby")
  eq(log, ["Hello Ruby", "Hola Ruby"])

  log = []
  removed = em.unsubscribe(id1)
  eq(removed, true)
  em.emit("greet", "User")
  eq(log, ["Hola User"])

  removed = em.unsubscribe(99999)
  eq(removed, false)

  sum_result = 0
  em.subscribe("add") { |a, b| sum_result = a + b }
  em.emit("add", 10, 20)
  eq(sum_result, 30)

end
