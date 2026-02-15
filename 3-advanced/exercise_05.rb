#################################################################
# EXERCISE 05
#################################################################

=begin

# Description
Mini Testing Framework

# Goal
- Implement a simple testing framework `MiniSpec`.
- `MiniSpec.describe(description, &block)`: Defines a test suite.
- Inside the block, `it(description, &block)`: Defines a test case.
- Inside the test case, `expect(actual).to_eq(expected)`: Asserts equality.
- If an assertion fails, record a failure message: `"Expected {expected}, got {actual}"`.
- `MiniSpec.run`: Executes all registered suites and returns an array of failure messages.
  - If all tests pass, return an empty array `[]`.
  - Failures should be formatted as: `"Suite '{suite}' Case '{case}': Expected {expected}, got {actual}"`.
- Supports multiple suites and multiple cases per suite.
- The framework must handle the execution context such that `expect` is available inside `it`.
- (Implicit challenge: This likely requires managing suites, cases, and expectations as separate concepts).

=end

#################################################################
# SOLUTION
#################################################################
module MiniSpec
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  MiniSpec.describe "Calculator" do
    it "adds numbers" do
      expect(1 + 1).to_eq(2)
    end

    it "fails correctly" do
      expect(2 + 2).to_eq(5)
    end
  end

  MiniSpec.describe "String" do
    it "concatenates" do
      expect("a" + "b").to_eq("ab")
    end
  end

  failures = MiniSpec.run
  eq(failures.size, 1)

  msg = failures.first
  expected_msg_part = "Suite 'Calculator' Case 'fails correctly': Expected 5, got 4"
  eq(msg, expected_msg_part)

  MiniSpec.reset
  failures = MiniSpec.run
  eq(failures.size, 0)

end
