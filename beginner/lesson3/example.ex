# Named function
defmodule Math do
  def add(a, b) do
    a + b
  end

  def multiply(x, y), do: x * y
end

# Using the function
IO.puts Math.add(2, 3)  # 5
IO.puts Math.multiply(4, 5)  # 20

# Anonymous function
square = fn x -> x * x end
IO.puts square.(5)  # 25

# Function as argument
double = fn n -> n * 2 end
result = double.(10)
IO.puts result  # 20
