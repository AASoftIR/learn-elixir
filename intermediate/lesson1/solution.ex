data = {:user, %{name: "Alice", age: 25}, ["coding", "reading"]}

{type, %{name: name}, [first_hobby | rest_hobbies]} = data

IO.puts "Type: #{type}"
IO.puts "Name: #{name}"
IO.puts "First hobby: #{first_hobby}"
IO.inspect rest_hobbies

# Bonus
case data do
  {:user, info, _} -> "User: #{info.name}"
  {:admin, _, _} -> "Admin access"
  _ -> "Unknown"
end |> IO.puts
