defmodule Greeter do
  def hello(name) do
    "Hello, #{name}!"
  end

  def goodbye(name) do
    "Goodbye, #{name}!"
  end
end

# Using alias
alias Greeter, as: G

IO.puts Greeter.hello("Alice")  # Hello, Alice!
IO.puts G.goodbye("Bob")  # Goodbye, Bob!

# Import
defmodule User do
  import Greeter

  def welcome(user) do
    hello(user) <> " Welcome to Elixir."
  end
end

IO.puts User.welcome("Charlie")  # Hello, Charlie! Welcome to Elixir.
