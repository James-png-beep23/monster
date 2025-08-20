defmodule Now2.Content.Floor do
  use Ecto.Schema
  import Ecto.Changeset

  schema "floors" do
    field :number, :integer

    belongs_to :apartment, Now2.Context.Apartment

    timestamps()
  end

  @doc false
  def changeset(floor, attrs) do
    floor
    |> cast(attrs, [:number, :apartment_id])
    |> validate_required([:number])

  end
end
