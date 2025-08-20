defmodule Now2.ContextFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Now2.Context` context.
  """

  @doc """
  Generate a apartment.
  """
  def apartment_fixture(attrs \\ %{}) do
    {:ok, apartment} =
      attrs
      |> Enum.into(%{
        name: "some name"
      })
      |> Now2.Context.create_apartment()

    apartment
  end
end
