# Spawn a process
pid = spawn(fn ->
  receive do
    {:hello, msg} -> IO.puts "Received: #{msg}"
  end
end)

# Send message
send(pid, {:hello, "World"})

# Wait a bit
Process.sleep(100)

# Self
IO.puts "My PID: #{inspect self()}"

# Multiple messages
pid2 = spawn(fn -> loop() end)

send(pid2, {:add, 1})
send(pid2, {:add, 2})
send(pid2, {:get, self()})

receive do
  {:sum, s} -> IO.puts "Sum: #{s}"
end

# Loop function
def loop(sum \\ 0) do
  receive do
    {:add, n} -> loop(sum + n)
    {:get, from} -> send(from, {:sum, sum})
  end
end
