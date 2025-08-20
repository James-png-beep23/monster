defmodule New4.Repo.Migrations.CreateApartments do
  use Ecto.Migration

  def change do
    create table(:apartments) do
      add :name, :string
      add :address, :string
      add :county, :string
      add :subcounty, :string
      add :area, :string

      timestamps()
    end
  end
end
