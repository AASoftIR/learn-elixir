# Quote
ast = quote do
  1 + 2
end
IO.inspect ast  # {:+, [context: Elixir, import: Kernel], [1, 2]}

# Simple macro
defmodule Math do
  defmacro add(a, b) do
    quote do
      unquote(a) + unquote(b)
    end
  end
end

# Use
require Math
Math.add(1, 2)  # 3

# Unless macro
defmacro my_unless(condition, do: block) do
  quote do
    if !unquote(condition) do
      unquote(block)
    end
  end
end

my_unless 1 == 2 do
  IO.puts "Not equal"
end
