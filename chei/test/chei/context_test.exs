defmodule Chei.ContextTest do
  use Chei.DataCase

  alias Chei.Context

  describe "propas" do
    alias Chei.Context.Propa

    import Chei.ContextFixtures

    @invalid_attrs %{name: nil}

    test "list_propas/0 returns all propas" do
      propa = propa_fixture()
      assert Context.list_propas() == [propa]
    end

    test "get_propa!/1 returns the propa with given id" do
      propa = propa_fixture()
      assert Context.get_propa!(propa.id) == propa
    end

    test "create_propa/1 with valid data creates a propa" do
      valid_attrs = %{name: "some name"}

      assert {:ok, %Propa{} = propa} = Context.create_propa(valid_attrs)
      assert propa.name == "some name"
    end

    test "create_propa/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Context.create_propa(@invalid_attrs)
    end

    test "update_propa/2 with valid data updates the propa" do
      propa = propa_fixture()
      update_attrs = %{name: "some updated name"}

      assert {:ok, %Propa{} = propa} = Context.update_propa(propa, update_attrs)
      assert propa.name == "some updated name"
    end

    test "update_propa/2 with invalid data returns error changeset" do
      propa = propa_fixture()
      assert {:error, %Ecto.Changeset{}} = Context.update_propa(propa, @invalid_attrs)
      assert propa == Context.get_propa!(propa.id)
    end

    test "delete_propa/1 deletes the propa" do
      propa = propa_fixture()
      assert {:ok, %Propa{}} = Context.delete_propa(propa)
      assert_raise Ecto.NoResultsError, fn -> Context.get_propa!(propa.id) end
    end

    test "change_propa/1 returns a propa changeset" do
      propa = propa_fixture()
      assert %Ecto.Changeset{} = Context.change_propa(propa)
    end
  end
end
