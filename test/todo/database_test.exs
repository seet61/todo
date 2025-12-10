defmodule Todo.DatabaseTest do
  use ExUnit.Case
  alias Todo.Database

  test "init" do
    {:ok, pid} = Database.start()
    assert pid != nil
    Database.terminate(:normal, nil)
  end

  test "data" do
    {:ok, pid} = Database.start()
    Database.store(:some_key, :some_value)
    assert :some_value == Database.get(:some_key)
    Database.terminate(:normal, pid)
  end
end
