# ETS example
table = :ets.new(:my_table, [:set, :protected])

:ets.insert(table, {:key1, "value1"})
:ets.insert(table, {:key2, 42})

IO.inspect :ets.lookup(table, :key1)  # [key1: "value1"]
IO.inspect :ets.lookup(table, :key2)  # [key2: 42]

# DETS
{:ok, dets} = :dets.open_file(:my_dets, [])
:dets.insert(dets, {:persistent, "data"})
IO.inspect :dets.lookup(dets, :persistent)
:dets.close(dets)
