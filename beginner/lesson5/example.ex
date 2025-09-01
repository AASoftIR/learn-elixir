# If example
age = 25
if age >= 18 do
  "Adult"
else
  "Minor"
end |> IO.puts  # Adult

# Unless
unless age < 18 do
  "Can vote"
end |> IO.puts  # Can vote

# Cond
cond do
  age < 13 -> "Child"
  age < 18 -> "Teen"
  true -> "Adult"
end |> IO.puts  # Adult

# Case
case age do
  n when n < 13 -> "Child"
  n when n < 18 -> "Teen"
  _ -> "Adult"
end |> IO.puts  # Adult
