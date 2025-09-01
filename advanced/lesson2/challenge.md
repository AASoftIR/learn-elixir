# Challenge: Mini App

Create a simple application with a supervisor and a worker that logs a message every second.

- Use Application, Supervisor, GenServer.
- In start, start supervisor with worker.
- Worker uses Process.send_after to loop.

Bonus: Add config for interval.

Hint: Structure as above, use :timer.send_interval in init.
