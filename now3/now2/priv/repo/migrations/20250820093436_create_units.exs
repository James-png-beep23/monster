defmodule Now2.Repo.Migrations.CreateUnits do
  use Ecto.Migration

  def change do
    create table(:units) do
      add :number, :integer

      add :floor_id, references(:floors, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end
  end
end
