#################################################################
# EXERCISE 04
#################################################################

=begin

# Description
Undo/Redo Text Editor

# Goal
- Implement a `TextEditor` class with a string buffer.
- `buffer`: Returns the current text.
- `write(text)`: Appends text to the buffer.
- `delete(count)`: Removes the last `count` characters from the buffer.
- `undo`: Reverts the last action (write or delete).
- `redo`: Re-applies the last undone action.
- Support multiple levels of undo/redo.
- If there is nothing to undo or redo, the method should do nothing.
- Any new action (`write`/`delete`) clears the redo history.

=end

#################################################################
# SOLUTION
#################################################################
class TextEditor
  # TODO: complete
end

#################################################################
# TEST
#################################################################
require_relative "../test/runner"

TestRunner.run do

  editor = TextEditor.new
  eq(editor.buffer, "")

  editor.write("Hello")
  eq(editor.buffer, "Hello")

  editor.write(" World")
  eq(editor.buffer, "Hello World")

  editor.undo
  eq(editor.buffer, "Hello")

  editor.redo
  eq(editor.buffer, "Hello World")

  editor.delete(6)
  eq(editor.buffer, "Hello")

  editor.undo
  eq(editor.buffer, "Hello World")

  editor.undo
  eq(editor.buffer, "Hello")

  editor.undo
  eq(editor.buffer, "")

  editor.redo
  eq(editor.buffer, "Hello")

  editor.write(" Ruby")
  eq(editor.buffer, "Hello Ruby")

  editor.redo
  eq(editor.buffer, "Hello Ruby")

end
