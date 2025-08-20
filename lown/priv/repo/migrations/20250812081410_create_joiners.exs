defmodule Lown.Repo.Migrations.CreateJoiners do
  use Ecto.Migration

  def change do
    create table("users_rentals", primary_key: false) do
      add :user_id,
          references(:users, on_delete: :delete_all),
          null: false

      add :apartment_id,
          references(:apartments, on_delete: :delete_all),
          null: false

      timestamps()
    end

    create unique_index(:users_rentals, [:user_id, :apartment_id])


    create table("users_units", primary_key: false) do
      add :user_id,
          references(:users, on_delete: :delete_all),
          null: false

      add :unit_id,
          references(:units, on_delete: :delete_all),
          null: false

      timestamps()
    end
    create unique_index(:users_units, [:user_id, :unit_id])
  end
end
