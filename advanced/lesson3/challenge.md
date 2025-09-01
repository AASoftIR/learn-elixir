# Challenge: Distributed Ping

Create a function that pings a remote node.

- Define ping(node) that sends a message to a process on remote node.
- The remote process echoes back.
- Use spawn and :rpc or send.

Bonus: Make it a GenServer on remote.

Hint: Use Node.connect, then send to pid on remote.
