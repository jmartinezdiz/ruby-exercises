#################################################################
# EXERCISE 05
#################################################################

=begin

# Description
Password Strength Scoring

# Goal
- Return a score and label for a password.
- Score rules:
  - length: +2 per char up to 20 chars
  - contains lowercase: +10
  - contains uppercase: +10
  - contains digit: +10
  - contains symbol from !@#$%^&*: +10
  - bonus: +10 if length >= 12 and has lowercase, uppercase, digit, and symbol
- Clamp score to a maximum of 90.
- Label rules:
  - Weak if score < 40
  - Medium if score < 70
  - Strong if score >= 70
- If password is nil, treat it as an empty string.

=end

#################################################################
# SOLUTION
#################################################################
def password_strength(password)
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  result = password_strength(nil)
  expected = { score: 0, label: "Weak"}
  eq(result, expected)

  result = password_strength("")
  expected = { score: 0, label: "Weak"}
  eq(result, expected)

  result = password_strength("aaaaaaaaaaaaaaaaaaaaaaaaa")
  expected = { score: 50, label: "Medium"}
  eq(result, expected)

  result = password_strength("Passw0rd!")
  expected = { score: 58, label: "Medium"}
  eq(result, expected)

  result = password_strength("Abcdef123456!")
  expected = { score: 76, label: "Strong"}
  eq(result, expected)

  result = password_strength("Abcdef123456!Abcdef123456$%Abcdef123456")
  expected = { score: 90, label: "Strong"}
  eq(result, expected)

end
