# Challenge: Logging Macro

Create a macro `log(level, message)` that prints "[LEVEL] message" if level is :info or :error.

- Use quote and unquote.
- Example: log(:info, "Starting...") -> "[INFO] Starting..."

Bonus: Add timestamp.

Hint: defmacro, quote do IO.puts ... end
