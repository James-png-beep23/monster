defmodule New4.ContextFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `New4.Context` context.
  """

  @doc """
  Generate a apartment.
  """
  def apartment_fixture(attrs \\ %{}) do
    {:ok, apartment} =
      attrs
      |> Enum.into(%{

      })
      |> New4.Context.create_apartment()

    apartment
  end
end
