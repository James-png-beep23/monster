defmodule Now2.Repo.Migrations.CreateFloors do
  use Ecto.Migration

  def change do
    create table(:floors) do
      add :number, :integer

      add :apartment_id, references(:apartments, on_delete: :delete_all), null: false

      timestamps()
    end
  end
end
