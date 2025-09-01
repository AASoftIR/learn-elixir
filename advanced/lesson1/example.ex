defmodule Worker do
  use GenServer

  def start_link do
    GenServer.start_link(__MODULE__, [])
  end

  def init(_) do
    {:ok, 0}
  end

  def handle_call(:crash, _from, _) do
    raise "Crash!"
  end
end

defmodule MySupervisor do
  use Supervisor

  def start_link do
    Supervisor.start_link(__MODULE__, [])
  end

  def init(_) do
    children = [
      Worker
    ]

    Supervisor.init(children, strategy: :one_for_one)
  end
end

# Usage
{:ok, sup} = MySupervisor.start_link()
[{_, worker, _, _}] = Supervisor.which_children(sup)
GenServer.call(worker, :crash)  # Will restart
