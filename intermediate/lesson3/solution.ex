defmodule PingPong do
  def start do
    pong = spawn(__MODULE__, :pong, [])
    spawn(__MODULE__, :ping, [pong, 5])
  end

  def ping(pong, 0) do
    send(pong, :stop)
  end

  def ping(pong, n) do
    send(pong, {:ping, self()})
    receive do
      :pong -> IO.puts "Ping received pong"
    end
    ping(pong, n - 1)
  end

  def pong do
    receive do
      {:ping, ping} ->
        IO.puts "Pong received ping"
        send(ping, :pong)
        pong()
      :stop -> :ok
    end
  end
end

PingPong.start()
Process.sleep(1000)  # Wait for messages
