defmodule Now2.Context.Apartment do
  use Ecto.Schema
  import Ecto.Changeset

  schema "apartments" do
    field :name, :string
    field :location, :string
    field :type, {:array, :string}

    has_many :floors, Now2.Content.Floor

    timestamps()
  end

  @doc false
  def changeset(apartment, attrs) do
    apartment
    |> cast(attrs, [:name, :location, :type])
    |> validate_required([:name, :location])
    |> validate_subset(:type, ["residential", "commercial", "mixed-use"])
  end
end
