# Start two nodes
# Terminal 1: iex --sname node1
# Terminal 2: iex --sname node2

# In node1
Node.connect(:node2@localhost)
:rpc.call(:node2@localhost, IO, :puts, ["Hello from node1"])

# In node2
Node.list()  # [:node1@localhost]

# Remote function
defmodule Remote do
  def hello do
    "Hello from #{Node.self()}"
  end
end

# In node1
:rpc.call(:node2@localhost, Remote, :hello, [])
