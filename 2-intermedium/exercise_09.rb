#################################################################
# EXERCISE 09
#################################################################

=begin

# Description
Pagination Helper

# Goal
- Implement a `PaginationHelper` class to handle pagination logic.
- Initialize with a collection (array) and items per page (integer).
- `item_count` returns the total number of items.
- `page_count` returns the total number of pages.
- `page_item_count(page_index)` returns the number of items on the given page. Return -1 for invalid page index.
- `page_index(item_index)` determines which page an item belongs to. Return -1 for invalid item index.

=end

#################################################################
# SOLUTION
#################################################################
class PaginationHelper
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  helper = PaginationHelper.new(["a", "b", "c", "d", "e", "f"], 4)

  eq(helper.page_count, 2)
  eq(helper.item_count, 6)
  eq(helper.page_item_count(0), 4)
  eq(helper.page_item_count(1), 2)
  eq(helper.page_item_count(2), -1)

  eq(helper.page_index(5), 1)
  eq(helper.page_index(2), 0)
  eq(helper.page_index(20), -1)
  eq(helper.page_index(-10), -1)

  helper_empty = PaginationHelper.new([], 10)
  eq(helper_empty.page_count, 0)
  eq(helper_empty.item_count, 0)
  eq(helper_empty.page_index(0), -1)

end
