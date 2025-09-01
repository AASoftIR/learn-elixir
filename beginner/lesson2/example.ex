# Examples of data types

# Atoms
status = :ok
error = :not_found

# Numbers
integer = 42
float = 3.14159

# Strings
greeting = "Hello, Elixir!"

# Booleans
is_fun = true

# Lists
numbers = [1, 2, 3, 4]
mixed = [1, "two", :three]

# Tuples
result = {:ok, "Success"}
error_tuple = {:error, "Something went wrong"}

# Maps
person = %{name: "Alice", age: 30, hobbies: ["coding", "coffee"]}

# Printing them
IO.puts "Status: #{status}"
IO.puts "Number: #{integer}"
IO.puts "Greeting: #{greeting}"
IO.inspect numbers  # For lists and maps, use inspect
IO.inspect person
