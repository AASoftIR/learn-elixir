# Basic recursion
defmodule Math do
  def factorial(0), do: 1
  def factorial(n), do: n * factorial(n - 1)
end

IO.puts Math.factorial(5)  # 120

# Tail recursion
defmodule Math do
  def factorial(n), do: factorial(n, 1)
  defp factorial(0, acc), do: acc
  defp factorial(n, acc), do: factorial(n - 1, n * acc)
end

IO.puts Math.factorial(5)  # 120

# Sum list
defmodule ListUtils do
  def sum([]), do: 0
  def sum([head | tail]), do: head + sum(tail)
end

IO.puts ListUtils.sum([1,2,3,4])  # 10
