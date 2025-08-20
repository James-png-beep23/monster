defmodule Now2.CunitFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Now2.Cunit` context.
  """

  @doc """
  Generate a unit.
  """
  def unit_fixture(attrs \\ %{}) do
    {:ok, unit} =
      attrs
      |> Enum.into(%{
        number: 42
      })
      |> Now2.Cunit.create_unit()

    unit
  end
end
