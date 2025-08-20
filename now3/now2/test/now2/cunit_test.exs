defmodule Now2.CunitTest do
  use Now2.DataCase

  alias Now2.Cunit

  describe "units" do
    alias Now2.Cunit.Unit

    import Now2.CunitFixtures

    @invalid_attrs %{number: nil}

    test "list_units/0 returns all units" do
      unit = unit_fixture()
      assert Cunit.list_units() == [unit]
    end

    test "get_unit!/1 returns the unit with given id" do
      unit = unit_fixture()
      assert Cunit.get_unit!(unit.id) == unit
    end

    test "create_unit/1 with valid data creates a unit" do
      valid_attrs = %{number: 42}

      assert {:ok, %Unit{} = unit} = Cunit.create_unit(valid_attrs)
      assert unit.number == 42
    end

    test "create_unit/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Cunit.create_unit(@invalid_attrs)
    end

    test "update_unit/2 with valid data updates the unit" do
      unit = unit_fixture()
      update_attrs = %{number: 43}

      assert {:ok, %Unit{} = unit} = Cunit.update_unit(unit, update_attrs)
      assert unit.number == 43
    end

    test "update_unit/2 with invalid data returns error changeset" do
      unit = unit_fixture()
      assert {:error, %Ecto.Changeset{}} = Cunit.update_unit(unit, @invalid_attrs)
      assert unit == Cunit.get_unit!(unit.id)
    end

    test "delete_unit/1 deletes the unit" do
      unit = unit_fixture()
      assert {:ok, %Unit{}} = Cunit.delete_unit(unit)
      assert_raise Ecto.NoResultsError, fn -> Cunit.get_unit!(unit.id) end
    end

    test "change_unit/1 returns a unit changeset" do
      unit = unit_fixture()
      assert %Ecto.Changeset{} = Cunit.change_unit(unit)
    end
  end
end
