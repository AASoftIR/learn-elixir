defmodule Counter do
  use GenServer

  def start_link do
    GenServer.start_link(__MODULE__, 0)
  end

  def init(count) do
    {:ok, count}
  end

  def handle_call(:get, _from, state) do
    {:reply, state, state}
  end

  def handle_call(:crash, _from, _) do
    raise "Boom!"
  end
end

defmodule CounterSupervisor do
  use Supervisor

  def start_link do
    Supervisor.start_link(__MODULE__, [])
  end

  def init(_) do
    children = [
      Counter
    ]

    Supervisor.init(children, strategy: :one_for_one)
  end
end

{:ok, sup} = CounterSupervisor.start_link()
[{_, pid, _, _}] = Supervisor.which_children(sup)
IO.puts GenServer.call(pid, :get)  # 0
GenServer.call(pid, :crash)  # Crashes, restarts
Process.sleep(100)
[{_, new_pid, _, _}] = Supervisor.which_children(sup)
IO.puts "Restarted: #{pid != new_pid}"  # true
