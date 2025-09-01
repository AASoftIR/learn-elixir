# Basic match
x = 42
IO.puts x  # 42

# Destructuring list
[head | tail] = [1, 2, 3, 4]
IO.puts "Head: #{head}, Tail: #{inspect tail}"  # Head: 1, Tail: [2,3,4]

# Tuple
{status, message} = {:ok, "Success"}
IO.puts "Status: #{status}, Message: #{message}"

# Map
person = %{name: "Bob", age: 30}
%{name: name} = person
IO.puts "Name: #{name}"

# Pin
y = 5
case 5 do
  ^y -> "Matches 5"
  _ -> "No match"
end |> IO.puts
