defmodule Chei.Context.Propa do
  use Ecto.Schema
  import Ecto.Changeset

schema "properties" do
    field :owner_name, :string
    field :owner_email, :string
    field :owner_phone, :string

    field :caretaker_name, :string
    field :caretaker_email, :string
    field :caretaker_phone, :string

    field :tenant_name, :string
    field :tenant_email, :string
    field :tenant_phone, :string

    field :property_type, {:array, :string}
    field :apartment_name, :string
    field :number_of_floors, :integer
    field :number_of_rooms_per_floor, :integer
    field :area, :decimal
    field :status_of_rooms, {:array, :string}
    field :location, :string
    field :price, :decimal
    field :room_desription, :string
    field :room_type, {:array, :string}
    field :roles, {:array, :string}

    timestamps()
  end

  def changeset(property, attrs) do
    property
    |> cast(attrs, [
      :owner_name, :owner_email, :owner_phone,
      :caretaker_name, :caretaker_email, :caretaker_phone,
      :tenant_name, :tenant_email, :tenant_phone,
      :property_type, :apartment_name, :number_of_floors,
      :number_of_rooms_per_floor, :area, :status_of_rooms,
      :location, :price, :room_desription, :room_type, :roles
    ])
    |> validate_required([ :owner_name, :owner_email, :owner_phone,
      :caretaker_name, :caretaker_email, :caretaker_phone,
      :tenant_name, :tenant_email, :tenant_phone, :apartment_name, :number_of_floors,
      :number_of_rooms_per_floor, :area,
      :location, :price, :room_desription,])

    |> validate_format(:owner_email, ~r/@/)
    |> validate_format(:caretaker_email, ~r/@/)
    |> validate_format(:tenant_email, ~r/@/)
    |> validate_subset(:roles, ["Owner", "Caretaker", "Tenant"])
    |> validate_subset(:property_type, ["Apartment", "Maisonette", "Bedsitter", "Studio"])
    |> validate_subset(:room_type, ["Single", "Double", "Triple", "Quadruple"])
    |> validate_subset(:status_of_rooms, ["Available", "Occupied", "Under Maintenance"])

    |> validate_length(:apartment_name, min: 1)
    |> validate_number(:price, greater_than: 0)
  end
end
