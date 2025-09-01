# Lesson 3: Processes and Concurrency

Elixir runs on BEAM, which handles millions of processes.

## Processes

- Lightweight, like threads but cheaper.
- Isolated, communicate via messages.
- spawn/1 to start, send/2 to message, receive to get.

## Concurrency

No shared state, so no locks. Use message passing.

Fun fact: Erlang (Elixir's base) was designed for telecom switches with 99.999% uptime. Processes are like phone calls – independent and fault-tolerant!
