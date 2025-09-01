defmodule KVStore do
  @table :kv_table

  def init do
    :ets.new(@table, [:set, :named_table, :public])
  end

  def put(key, value) do
    :ets.insert(@table, {key, value})
  end

  def get(key) do
    case :ets.lookup(@table, key) do
      [{^key, value}] -> value
      [] -> :not_found
    end
  end

  def delete(key) do
    :ets.delete(@table, key)
  end

  def list_all do
    :ets.tab2list(@table)
  end
end

KVStore.init()
KVStore.put(:name, "Alice")
KVStore.put(:age, 30)
IO.puts KVStore.get(:name)  # Alice
IO.inspect KVStore.list_all()  # List of tuples
KVStore.delete(:age)
IO.puts KVStore.get(:age)  # :not_found
