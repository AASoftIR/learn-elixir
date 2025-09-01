defmodule Counter do
  use GenServer

  # Client API
  def start_link(initial) do
    GenServer.start_link(__MODULE__, initial)
  end

  def increment(pid) do
    GenServer.cast(pid, :increment)
  end

  def get_count(pid) do
    GenServer.call(pid, :get)
  end

  # Server callbacks
  def init(initial) do
    {:ok, initial}
  end

  def handle_cast(:increment, state) do
    {:noreply, state + 1}
  end

  def handle_call(:get, _from, state) do
    {:reply, state, state}
  end
end

# Usage
{:ok, pid} = Counter.start_link(0)
Counter.increment(pid)
Counter.increment(pid)
IO.puts Counter.get_count(pid)  # 2
