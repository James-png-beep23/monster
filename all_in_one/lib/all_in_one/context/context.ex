defmodule AllInOne.Context do
  alias AllInOne.Property
  alias AllInOne.Repo
  import Ecto.Query, warn: false

  def list_properties do
    Repo.all(Property)
  end

  def get_property!(id) do
    Repo.get!(Property, id)

  end

  def create_property(attrs \\ %{}) do
    %Property{}
    |> Property.changeset(attrs)
    |> Repo.insert()
  end

  def update_property(%Property{} = property, attrs) do
    property
    |> Property.changeset(attrs)
    |> Repo.update()
  end

  def delete_property(%Property{} = property) do
    Repo.delete(property)
  end

  def change_property(%Property{} = property) do
    Property.changeset(property, %{})
  end

  def search_properties(query) do
    from(p in Property,
      where: ilike(p.apartment_name, ^"%#{query}%") or
             ilike(p.location, ^"%#{query}%") or
             ilike(p.owner_name, ^"%#{query}%") or
             ilike(p.tenant_name, ^"%#{query}%")
    )
    |> Repo.all()
  end

end
