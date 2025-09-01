# Simple application structure
# In mix.exs
defmodule MyApp.MixProject do
  use Mix.Project

  def project do
    [
      app: :my_app,
      version: "0.1.0",
      elixir: "~> 1.14",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {MyApp, []}
    ]
  end

  defp deps do
    []
  end
end

# In lib/my_app.ex
defmodule MyApp do
  use Application

  def start(_type, _args) do
    children = [
      MyApp.Worker
    ]

    Supervisor.start_link(children, strategy: :one_for_one)
  end
end

# In lib/my_app/worker.ex
defmodule MyApp.Worker do
  use GenServer

  def start_link do
    GenServer.start_link(__MODULE__, [])
  end

  def init(_) do
    {:ok, :state}
  end
end
