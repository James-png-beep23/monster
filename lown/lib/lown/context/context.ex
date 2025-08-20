defmodule Lown.Properties do
  import Ecto.Query, warn: false
  alias Lown.Repo
  alias Lown.Properties.Apartment
  alias Lown.Properties.Floor

  def list_apartments do
    Repo.all(from a in Apartment, limit: 50)
    |> Repo.preload(:floors)

  end

  def list_floors do
    Repo.all(Floor)
    |> Repo.preload(:units)
  end

  def get_floor!(id) do
    Repo.get!(Floor, id)
    |> Repo.preload(:units)
  end

  def change_floor(%Floor{} = floor, attrs \\ %{}) do
    Floor.changeset(floor, attrs)
  end

  def update_floor(%Floor{} = floor, attrs) do
    Floor.changeset(floor, attrs)
    |> Repo.update()
  end

  def create_floor(attrs \\ %{}) do
    %Floor{}
    |> Floor.changeset(attrs)
    |> Repo.insert()
  end

  @spec get_apartment!(any()) ::
          nil | [%{optional(atom()) => any()}] | %{optional(atom()) => any()}
  def get_apartment!(id) do
     Repo.get!(Apartment, id)
     |> Repo.preload(:floors)

  end

  @spec create_apartment(
          :invalid
          | %{optional(:__struct__) => none(), optional(atom() | binary()) => any()}
        ) :: any()
  def create_apartment(attrs \\ %{}) do
    %Apartment{}
    |> Apartment.changeset(attrs)
    |> Repo.insert()
  end

def create_floor(%Apartment{} = apartment, attrs) do
  apartment
  |> Ecto.build_assoc(:floors)
  |> Floor.changeset(attrs)
  |> Repo.insert()
end

  def update_apartment(%Apartment{} = apartment, attrs) do
  Apartment.changeset(apartment, attrs)
  |> Repo.update()
end

  def delete_apartment(%Apartment{} = apartment) do
    Repo.delete(apartment)
  end


  def change_apartment(%Apartment{} = apartment, attrs \\ %{}) do
    Apartment.changeset(apartment, attrs)
  end

  def list_floors(apartment) do
    Repo.all(from f in Floor, where: f.apartment_id == ^apartment.id)
    |> Repo.preload(:units)
  end

end
