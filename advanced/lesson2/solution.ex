defmodule LoggerApp do
  use Application

  def start(_type, _args) do
    children = [
      LoggerApp.Logger
    ]

    Supervisor.start_link(children, strategy: :one_for_one)
  end
end

defmodule LoggerApp.Logger do
  use GenServer

  def start_link do
    GenServer.start_link(__MODULE__, [])
  end

  def init(_) do
    Process.send_after(self(), :log, 1000)
    {:ok, 0}
  end

  def handle_info(:log, count) do
    IO.puts "Log message ##{count + 1}"
    Process.send_after(self(), :log, 1000)
    {:noreply, count + 1}
  end
end

# To run: LoggerApp.start(:normal, []) but since script, simulate
{:ok, _} = LoggerApp.Logger.start_link()
Process.sleep(5000)  # Logs for 5 seconds
