#################################################################
# EXERCISE 18
#################################################################

=begin

# Description
Define a Product Object

# Goal
- Define a Product class with:
  - title (reader)
  - price (reader)
- Implement discounted_price(percent) that returns:
  - price reduced by percent
  - rounded to 2 decimals

=end

#################################################################
# SOLUTION
#################################################################
# TODO: complete

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  product = Product.new("Notebook", 100)
  eq(product.title, "Notebook")
  eq(product.price, 100)

  raises{ product.title = "Book" }
  raises{ product.price = 10 }

  result = product.discounted_price(0)
  expected = 100.0
  eq(result, expected)

  result = product.discounted_price(25)
  expected = 75.0
  eq(result, expected)

  result = Product.new("Pen", 9.99).discounted_price(15)
  expected = 8.49
  eq(result, expected)

end
