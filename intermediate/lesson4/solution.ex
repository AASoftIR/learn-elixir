defmodule Stack do
  use GenServer

  def start_link do
    GenServer.start_link(__MODULE__, [])
  end

  def push(pid, item) do
    GenServer.cast(pid, {:push, item})
  end

  def pop(pid) do
    GenServer.call(pid, :pop)
  end

  def peek(pid) do
    GenServer.call(pid, :peek)
  end

  def init(stack) do
    {:ok, stack}
  end

  def handle_cast({:push, item}, stack) do
    {:noreply, [item | stack]}
  end

  def handle_call(:pop, _from, []) do
    {:reply, :empty, []}
  end

  def handle_call(:pop, _from, [h | t]) do
    {:reply, h, t}
  end

  def handle_call(:peek, _from, []) do
    {:reply, :empty, []}
  end

  def handle_call(:peek, _from, [h | _] = stack) do
    {:reply, h, stack}
  end
end

{:ok, pid} = Stack.start_link()
Stack.push(pid, 1)
Stack.push(pid, 2)
Stack.push(pid, 3)
IO.puts Stack.peek(pid)  # 3
IO.puts Stack.pop(pid)  # 3
IO.puts Stack.pop(pid)  # 2
