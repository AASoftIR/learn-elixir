defmodule CounterTest do
  use ExUnit.Case

  setup do
    {:ok, pid} = Counter.start_link(0)
    %{counter: pid}
  end

  test "starts with initial value", %{counter: pid} do
    assert Counter.get_count(pid) == 0
  end

  test "increments", %{counter: pid} do
    Counter.increment(pid)
    assert Counter.get_count(pid) == 1
  end

  test "multiple increments", %{counter: pid} do
    Counter.increment(pid)
    Counter.increment(pid)
    Counter.increment(pid)
    assert Counter.get_count(pid) == 3
  end
end

# Counter module as before
