defmodule Lown.Repo.Migrations.CreateRental do
  use Ecto.Migration

  def change do
    create table(:users) do
      add :name, :string
      add :email, :string
      add :phone, :string
      add :role, {:array, :string}, default: ["tenant"]


      timestamps()
    end

    create table(:apartments) do
      add :name, :string
      add :location, :string

      timestamps()
    end

    create table(:floors) do
      add :number, :integer
      add :apartment_id, references(:apartments, on_delete: :delete_all)

      timestamps()
    end

    create table(:units) do
      add :name, :string
      add :size, :integer
      add :status, :string, default: "available"
      add :active, :boolean, default: true
      add :floor_id, references(:floors, on_delete: :delete_all)

      timestamps()
    end

    create table(:tenants) do
      add :name, :string
      add :email, :string
      add :phone, :string
      add :start_date, :date
      add :end_date, :date
      add :rent_amount, :decimal, precision: 10, scale: 2
      add :unit_id, references(:units, on_delete: :delete_all)


      timestamps()
    end

    create index(:users, [:email], unique: true)
    create index(:tenants, [:unit_id])
  end

end
