defmodule New4.Context do
  @moduledoc """
  The Context context.
  """

  import Ecto.Query, warn: false
  alias New4.Repo

  alias New4.Context.Apartment


  def list_apartments do
    Repo.all(Apartment)
  end


  def get_apartment!(id), do: Repo.get!(Apartment, id)


  def create_apartment(attrs \\ %{}) do
  
    %Apartment{}
    |> Apartment.changeset(attrs)
    |> Repo.insert()
  end


  def update_apartment(%Apartment{} = apartment, attrs) do
    apartment
    |> Apartment.changeset(attrs)
    |> Repo.update()
  end


  def delete_apartment(%Apartment{} = apartment) do
    Repo.delete(apartment)
  end


  def change_apartment(%Apartment{} = apartment, attrs \\ %{}) do
    Apartment.changeset(apartment, attrs)
  end
end
