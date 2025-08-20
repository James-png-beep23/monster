defmodule Lown.Properties.Unit do
  use Ecto.Schema
  import Ecto.Changeset

  schema "units" do
    field :name, :string
    field :size, :integer
    field :status, :string, default: "available"
    field :active, :boolean, default: true

    belongs_to :floor, Lown.Properties.Floor
    has_many :tenants, Lown.Rentals.Tenant
    many_to_many :users, Lown.Accounts.User, join_through: "users_units"

    timestamps()
  end

  def changeset(unit, attrs) do
    unit
    |> cast(attrs, [:name, :size, :status, :active, :floor_id])
    |> validate_required([:name, :size, :floor_id])
  end
end