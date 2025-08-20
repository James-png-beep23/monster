defmodule New4.Context.Apartment do
  use Ecto.Schema
  import Ecto.Changeset

  schema "apartments" do


    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(apartment, attrs) do
    apartment
    |> cast(attrs, [])
    |> validate_required([])
  end
end
