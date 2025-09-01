defmodule Recursion do
  # Basic fib
  def fib(0), do: 0
  def fib(1), do: 1
  def fib(n), do: fib(n-1) + fib(n-2)

  # Tail fib
  def fib_tail(n), do: fib_tail(n, 0, 1)
  defp fib_tail(0, a, _), do: a
  defp fib_tail(n, a, b), do: fib_tail(n-1, b, a+b)

  # Reverse list
  def reverse(list), do: reverse(list, [])
  defp reverse([], acc), do: acc
  defp reverse([h | t], acc), do: reverse(t, [h | acc])
end

IO.puts Recursion.fib(10)  # 55
IO.puts Recursion.fib_tail(10)  # 55
IO.inspect Recursion.reverse([1,2,3,4])  # [4,3,2,1]
