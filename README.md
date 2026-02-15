# Ruby exercises

A curated collection of simple Ruby exercises designed to practice and improve programming skills, ranging from basic logic to more advanced.

## 📋 Requirements

- **Ruby**: 4.0.1 or higher

## 📂 Exercises structure

The exercises are organized in folders by difficulty level:

- **/1-basics**: Fundamental concepts, string manipulation, loops, and basic algorithms.
- **/2-intermedium**: Object-oriented programming, data structures, and complex logic.
- **/3-advanced**: Design patterns, metaprogramming, and system architecture challenges.

## 🚀 How to run

Each exercise file is self-contained and includes its own set of tests at the bottom of the file. To run an exercise, simply execute the file using the Ruby interpreter.

### Steps

1. **Open the exercise file**:
   Navigate to the desired folder (e.g., `1-basics/exercise_01.rb`).

2. **Implement the solution**:
   Look for the `TODO: complete` comment or the empty method/class definition and write your code there.

3. **Run the file**:
   Execute the following command in your terminal from the project root:

   ```bash
   ruby 1-basics/exercise_01.rb
   ```

4. **Check the output**:
   The custom test runner will output the results of the assertions.
   - ✅ **Success**: All assertions passed.
   - ❌ **Failure**: An error or assertion failure occurred.

## 🛠 Testing Framework

This project uses a lightweight, custom `TestRunner` defined in `test/runner.rb`. It provides simple assertion methods:

- `eq(result, expected)`: Checks if the result matches the expected value.
- `raises { ... }`: Verifies that the block raises an error.

You do not need to install any external gems to do these exercises.
