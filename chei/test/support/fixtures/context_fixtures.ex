defmodule Chei.ContextFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Chei.Context` context.
  """

  @doc """
  Generate a propa.
  """
  def propa_fixture(attrs \\ %{}) do
    {:ok, propa} =
      attrs
      |> Enum.into(%{
        name: "some name"
      })
      |> Chei.Context.create_propa()

    propa
  end
end
