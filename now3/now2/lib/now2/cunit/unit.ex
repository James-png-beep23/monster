defmodule Now2.Cunit.Unit do
  @moduledoc """
  The Unit context.
  """

  use Ecto.Schema

  import Ecto.Changeset

  schema "units" do
    field :number, :integer

    belongs_to :floor, Now2.Content.Floor

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(unit, attrs) do
    unit
    |> cast(attrs, [:number, :floor_id])
    |> validate_required([:number])
  end
end
