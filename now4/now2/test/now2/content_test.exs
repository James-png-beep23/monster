defmodule Now2.ContentTest do
  use Now2.DataCase

  alias Now2.Content

  describe "floors" do
    alias Now2.Content.Floor

    import Now2.ContentFixtures

    @invalid_attrs %{number: nil}

    test "list_floors/0 returns all floors" do
      floor = floor_fixture()
      assert Content.list_floors() == [floor]
    end

    test "get_floor!/1 returns the floor with given id" do
      floor = floor_fixture()
      assert Content.get_floor!(floor.id) == floor
    end

    test "create_floor/1 with valid data creates a floor" do
      valid_attrs = %{number: 42}

      assert {:ok, %Floor{} = floor} = Content.create_floor(valid_attrs)
      assert floor.number == 42
    end

    test "create_floor/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Content.create_floor(@invalid_attrs)
    end

    test "update_floor/2 with valid data updates the floor" do
      floor = floor_fixture()
      update_attrs = %{number: 43}

      assert {:ok, %Floor{} = floor} = Content.update_floor(floor, update_attrs)
      assert floor.number == 43
    end

    test "update_floor/2 with invalid data returns error changeset" do
      floor = floor_fixture()
      assert {:error, %Ecto.Changeset{}} = Content.update_floor(floor, @invalid_attrs)
      assert floor == Content.get_floor!(floor.id)
    end

    test "delete_floor/1 deletes the floor" do
      floor = floor_fixture()
      assert {:ok, %Floor{}} = Content.delete_floor(floor)
      assert_raise Ecto.NoResultsError, fn -> Content.get_floor!(floor.id) end
    end

    test "change_floor/1 returns a floor changeset" do
      floor = floor_fixture()
      assert %Ecto.Changeset{} = Content.change_floor(floor)
    end
  end
end
