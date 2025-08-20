defmodule Now2.Repo.Migrations.CreateApartments do
  use Ecto.Migration

  def change do
    create table(:apartments) do
      add :name, :string
      add :location, :string
      add :type, {:array, :string}


      timestamps()
    end
  end
end
