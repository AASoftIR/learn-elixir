# Challenge: Simple KV Store

Create a module that uses ETS for key-value storage.

- put(key, value)
- get(key) -> value or :not_found
- delete(key)

Use a named table.

Test by putting some values, getting, deleting.

Bonus: Add a list_all function.

Hint: Use :ets.new with :named_table, :set.
