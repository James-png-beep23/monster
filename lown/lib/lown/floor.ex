defmodule Lown.Properties.Floor do
  use Ecto.Schema
  import Ecto.Changeset

  schema "floors" do
    field :number, :integer

    belongs_to :apartment, Lown.Properties.Apartment
    has_many :units, Lown.Properties.Unit

    timestamps()
  end

  def changeset(floor, attrs) do
    floor
    |> cast(attrs, [:number, :apartment_id])
    |> validate_required([:number, :apartment_id])
  end
end