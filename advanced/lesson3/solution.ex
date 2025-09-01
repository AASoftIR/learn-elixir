# Assuming nodes are connected
# On remote node, start a receiver
receiver = spawn(fn ->
  receive do
    {:ping, from} -> send(from, :pong)
  end
end)

# On local
defmodule Ping do
  def ping(remote_node, receiver_pid) do
    send({receiver_pid, remote_node}, {:ping, self()})
    receive do
      :pong -> "Pong from #{remote_node}"
    after 1000 -> "Timeout"
    end
  end
end

# Usage: Ping.ping(:remote@localhost, receiver)
