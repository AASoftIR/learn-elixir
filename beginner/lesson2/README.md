# Lesson 2: Basic Syntax and Data Types

Elixir has a rich set of data types. No primitives vs objects drama here – everything is an expression.

## Key Data Types

- **Atoms**: Constants like :ok, :error. Start with : and are unique.
- **Integers**: 42, 0x1F (hex), 0b1010 (binary).
- **Floats**: 3.14, 1.0e-3.
- **Strings**: "Hello", use double quotes.
- **Booleans**: true, false.
- **Lists**: [1, 2, 3], can have mixed types.
- **Tuples**: {:ok, "data"}, fixed size, fast access.
- **Maps**: %{name: "Alice", age: 30}, key-value pairs.

## Syntax Notes

- No semicolons needed (but can use for multiple statements).
- Variables start with lowercase or _.
- Immutable: Once assigned, can't change.

Fun fact: Atoms are like enums on steroids – they're global and memory-efficient. But don't create too many, or you'll atom-bomb your VM!
