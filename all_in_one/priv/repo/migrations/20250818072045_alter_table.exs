defmodule AllInOne.Repo.Migrations.AlterTable do
  use Ecto.Migration

  def change do
    alter table(:properties) do
      remove :room_desription
      add :room_description, :string
    end

    create index(:properties, [:apartment_name])
    create index(:properties, [:location])
    create index(:properties, [:owner_name])
    create index(:properties, [:tenant_name])

  end
end
