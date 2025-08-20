defmodule Lown.Properties.Apartment do
  use Ecto.Schema
  import Ecto.Changeset
  alias Lown.Properties.Floor

  schema "apartments" do
    field :name, :string
    field :location, :string

    has_many :floors, Lown.Properties.Floor
    many_to_many :users, Lown.Accounts.User, join_through: "users_rentals"

    timestamps()
  end

  def changeset(apartment, attrs) do
    apartment
    |> cast(attrs, [:name, :location])
    |> validate_required([:name])
    |> cast_assoc(:floors, with: &Floor.changeset/2)

  end
end
