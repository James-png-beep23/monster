defmodule Now2.ContentFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Now2.Content` context.
  """

  @doc """
  Generate a floor.
  """
  def floor_fixture(attrs \\ %{}) do
    {:ok, floor} =
      attrs
      |> Enum.into(%{
        number: 42
      })
      |> Now2.Content.create_floor()

    floor
  end
end
