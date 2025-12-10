defmodule Todo.ServerTest do
  use ExUnit.Case
  alias Todo.Server

  test "check with GenServer" do
    {:ok, pid} = Server.start()

    Server.add_entry(pid, %{date: ~D[2018-12-19], title: "Dentist"})
    Server.add_entry(pid, %{date: ~D[2018-12-20], title: "Shopping"})
    Server.add_entry(pid, %{date: ~D[2018-12-19], title: "Movies"})

    assert [
             %{date: ~D[2018-12-19], id: 1, title: "Dentist"},
             %{date: ~D[2018-12-19], id: 3, title: "Movies"}
           ] == Server.get(pid, ~D[2018-12-19])
  end

  test "update_entry" do
    {:ok, pid} = Server.start()

    Server.add_entry(pid, %{date: ~D[2018-12-19], title: "Dentist"})
    Server.add_entry(pid, %{date: ~D[2018-12-20], title: "Shopping"})
    Server.add_entry(pid, %{date: ~D[2018-12-19], title: "Movies"})

    Server.update_entry(pid, 1, &Map.put(&1, :date, ~D[2018-12-20]))

    assert [
             %{id: 3, date: ~D[2018-12-19], title: "Movies"}
           ] == Server.get(pid, ~D[2018-12-19])

    assert [
             %{id: 1, date: ~D[2018-12-20], title: "Dentist"},
             %{id: 2, date: ~D[2018-12-20], title: "Shopping"}
           ] == Server.get(pid, ~D[2018-12-20])
  end

  test "delete_entry" do
    {:ok, pid} = Server.start()

    Server.add_entry(pid, %{date: ~D[2018-12-19], title: "Dentist"})
    Server.add_entry(pid, %{date: ~D[2018-12-20], title: "Shopping"})
    Server.add_entry(pid, %{date: ~D[2018-12-19], title: "Movies"})

    Server.delete_entry(pid, 2)

    assert [
             %{id: 1, date: ~D[2018-12-19], title: "Dentist"},
             %{id: 3, date: ~D[2018-12-19], title: "Movies"}
           ] == Server.get(pid, ~D[2018-12-19])
  end
end
