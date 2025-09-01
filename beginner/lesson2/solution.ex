mood = :excited
numbers = [7, 42, 99]
status = {:ok, "Learning Elixir!"}
info = %{name: "Coder", age: 25, hobbies: ["Elixir", "FP", "Cats"]}

IO.puts "Mood: #{mood}"
IO.inspect numbers
IO.inspect status
IO.inspect info

# Bonus sentence
IO.puts "I am #{mood}, my favorite numbers are #{inspect numbers}, status is #{inspect status}, and I like #{Enum.join(info.hobbies, ", ")}."
