defmodule New4.ContextTest do
  use New4.DataCase

  alias New4.Context

  describe "apartments" do
    alias New4.Context.Apartment

    import New4.ContextFixtures

    @invalid_attrs %{}

    test "list_apartments/0 returns all apartments" do
      apartment = apartment_fixture()
      assert Context.list_apartments() == [apartment]
    end

    test "get_apartment!/1 returns the apartment with given id" do
      apartment = apartment_fixture()
      assert Context.get_apartment!(apartment.id) == apartment
    end

    test "create_apartment/1 with valid data creates a apartment" do
      valid_attrs = %{}

      assert {:ok, %Apartment{} = apartment} = Context.create_apartment(valid_attrs)
    end

    test "create_apartment/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Context.create_apartment(@invalid_attrs)
    end

    test "update_apartment/2 with valid data updates the apartment" do
      apartment = apartment_fixture()
      update_attrs = %{}

      assert {:ok, %Apartment{} = apartment} = Context.update_apartment(apartment, update_attrs)
    end

    test "update_apartment/2 with invalid data returns error changeset" do
      apartment = apartment_fixture()
      assert {:error, %Ecto.Changeset{}} = Context.update_apartment(apartment, @invalid_attrs)
      assert apartment == Context.get_apartment!(apartment.id)
    end

    test "delete_apartment/1 deletes the apartment" do
      apartment = apartment_fixture()
      assert {:ok, %Apartment{}} = Context.delete_apartment(apartment)
      assert_raise Ecto.NoResultsError, fn -> Context.get_apartment!(apartment.id) end
    end

    test "change_apartment/1 returns a apartment changeset" do
      apartment = apartment_fixture()
      assert %Ecto.Changeset{} = Context.change_apartment(apartment)
    end
  end
end
