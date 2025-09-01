# In test/math_test.exs
defmodule MathTest do
  use ExUnit.Case

  test "addition" do
    assert Math.add(1, 2) == 3
  end

  test "factorial" do
    assert Math.factorial(5) == 120
  end
end

# Math module
defmodule Math do
  def add(a, b), do: a + b
  def factorial(0), do: 1
  def factorial(n), do: n * factorial(n - 1)
end
