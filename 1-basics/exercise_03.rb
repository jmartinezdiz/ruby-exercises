#################################################################
# EXERCISE 03
#################################################################

=begin

# Description
Bank Account

# Goal
- Implement a `BankAccount` class with a balance.
- `deposit` adds a positive amount and returns the new balance.
- `withdraw` removes a positive amount only if there are enough funds.
- `withdraw` returns true if it succeeds, false otherwise (no change).

=end

#################################################################
# SOLUTION
#################################################################
class BankAccount
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  eq(BankAccount.new.balance, 0)

  eq(BankAccount.new(50).balance, 50)

  bank_account = BankAccount.new(50)
  eq(bank_account.deposit(20), 70)
  eq(bank_account.balance, 70)

  bank_account = BankAccount.new(50)
  eq(bank_account.withdraw(20), 30)
  eq(bank_account.balance, 30)

  raises{ BankAccount.new(50).deposit(-10) }

  raises{ BankAccount.new(50).withdraw(-10) }

  raises{ BankAccount.new(50).withdraw(60) }

end
