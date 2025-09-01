# Challenge: Stack GenServer

Create a GenServer for a stack (LIFO).

- push(item)
- pop() -> item or :empty
- peek() -> item or :empty

Use handle_call for pop and peek, handle_cast for push.

Test by pushing 1,2,3, popping, peeking.

Hint: State is a list, push with [item | list], pop with case list.
