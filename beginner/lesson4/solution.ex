defmodule Messenger do
  def send_message(to, msg) do
    "Sending to #{to}: #{msg}"
  end

  def read_message(from, msg) do
    "From #{from}: #{msg}"
  end
end

alias Messenger, as: Msg

IO.puts Msg.send_message("Alice", "Hello!")
IO.puts Msg.read_message("Bob", "Hi back!")

# Bonus
defmodule Messenger do
  def send_with_time(to, msg) do
    time = DateTime.utc_now |> DateTime.to_string
    "At #{time}, sending to #{to}: #{msg}"
  end
end

IO.puts Messenger.send_with_time("Eve", "Time-sensitive message")
