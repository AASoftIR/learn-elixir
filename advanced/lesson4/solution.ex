defmodule Logger do
  defmacro log(level, message) do
    quote do
      if unquote(level) in [:info, :error] do
        IO.puts "[#{String.upcase(Atom.to_string(unquote(level)))}] #{unquote(message)}"
      end
    end
  end
end

require Logger
Logger.log(:info, "App started")
Logger.log(:debug, "This won't print")
Logger.log(:error, "Something wrong")
