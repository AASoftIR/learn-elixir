defmodule Age do
  def categorize_age(age) do
    cond do
      age < 0 or age > 150 -> "Invalid"
      age < 13 -> "Child"
      age < 18 -> "Teen"
      age < 65 -> "Adult"
      true -> "Senior"
    end
  end
end

IO.puts Age.categorize_age(10)  # Child
IO.puts Age.categorize_age(25)  # Adult
IO.puts Age.categorize_age(70)  # Senior
IO.puts Age.categorize_age(-5)  # Invalid
