defmodule AllInOne.Repo.Migrations.CreateProperty do
  use Ecto.Migration

  def change do
    create table(:properties) do
      add :owner_name, :string
      add :owner_email, :string
      add :owner_phone, :string

      add :caretaker_name, :string
      add :caretaker_email, :string
      add :caretaker_phone, :string

      add :tenant_name, :string
      add :tenant_email, :string
      add :tenant_phone, :string

      add :property_type, {:array, :string}
      add :apartment_name, :string
      add :number_of_floors, :integer
      add :number_of_rooms_per_floor, :integer
      add :area, :decimal
      add :status_of_rooms, {:array, :string}
      add :location, :string
      add :price, :decimal
      add :room_desription, :string
      add :room_type, {:array, :string}
      add :roles, {:array, :string}



      timestamps()
    end

  end
end
