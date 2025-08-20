defmodule Lown.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :name, :string
    field :email, :string
    field :phone, :string
    field :role, {:array, :string}, default: ["tenant"]

    many_to_many :apartments, Lown.Properties.Apartment, join_through: "users_rentals"
    many_to_many :units, Lown.Properties.Unit, join_through: "users_units"

    timestamps()
  end

  def changeset(user, attrs) do
    user
    |> cast(attrs, [:name, :email, :phone, :role])
    |> validate_required([:name, :email])
    |> unique_constraint(:email)
  end
end