defmodule Lown.Rentals.Tenant do
  use Ecto.Schema
  import Ecto.Changeset

  schema "tenants" do
    field :name, :string
    field :email, :string
    field :phone, :string
    field :start_date, :date
    field :end_date, :date
    field :rent_amount, :decimal

    belongs_to :unit, Lown.Properties.Unit

    timestamps()
  end

  def changeset(tenant, attrs) do
    tenant
    |> cast(attrs, [:name, :email, :phone, :start_date, :end_date, :rent_amount, :unit_id])
    |> validate_required([:name, :email, :start_date, :unit_id])
  end
end