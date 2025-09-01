# Lesson 3: Functions

Functions are the heart of Elixir. Everything is a function call, even operators like +.

## Defining Functions

Use `def` for named functions in modules, `defp` for private.

Syntax: def function_name(arg1, arg2) do ... end

Or short: def func(arg), do: expression

## Anonymous Functions

Use `fn arg -> body end`

Call with .(args)

## Calling Functions

module.function(args) or just function if in same module.

Fun fact: Elixir functions can have multiple clauses with pattern matching. It's like having superpowers for function definitions!
