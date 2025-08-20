defmodule Now2.Content do
  @moduledoc """
  The Content context.
  """

  import Ecto.Query, warn: false
  alias Now2.Repo

  alias Now2.Content.Floor
  alias Now2.Context.Apartment

  @doc """
  Returns the list of floors.

  ## Examples

      iex> list_floors()
      [%Floor{}, ...]

  """
  def create_floor(attrs) do
  number = Map.get(attrs, "number") || Map.get(attrs, :number)
  apartment_id = Map.get(attrs, "apartment_id") || Map.get(attrs, :apartment_id)

  cond do
    is_binary(number) ->
      create_multiple(String.to_integer(number), apartment_id)

    is_integer(number) ->
      create_multiple(number, apartment_id)

    true ->
      {:error, "Invalid number"}
  end
end

defp create_multiple(n, apartment_id) when n > 1 do
  Repo.transaction(fn ->
    for i <- 1..n do
      %Floor{}
      |> Floor.changeset(%{number: i, apartment_id: apartment_id})
      |> Repo.insert!()
    end
  end)

  {:ok, :created_multiple}
end

defp create_multiple(1, apartment_id) do
  %Floor{}
  |> Floor.changeset(%{number: 1, apartment_id: apartment_id})
  |> Repo.insert()
end

#   def create_floor(attrs \\ %{}) do
#   number = Map.get(attrs, "number") || Map.get(attrs, :number)
#   apartment_id = Map.get(attrs, "apartment_id") || Map.get(attrs, :apartment_id)

#   case number do
#     n when is_binary(n) -> create_multiple(String.to_integer(n), apartment_id)
#     n when is_integer(n) -> create_multiple(n, apartment_id)
#     _ -> {:error, "Invalid number"}
#   end
# end

# defp create_multiple(n, apartment_id) when n > 1 do
#   Repo.transaction(fn ->
#     for i <- 1..n do
#       %Floor{}
#       |> Floor.changeset(%{number: i, apartment_id: apartment_id})
#       |> Repo.insert!()
#     end
#   end)

#   {:ok, :created_multiple}
# end

# defp create_multiple(1, apartment_id) do
#   %Floor{}
#   |> Floor.changeset(%{number: 1, apartment_id: apartment_id})
#   |> Repo.insert()
# end

  def list_floors do
  Floor
  |> Repo.all()
  |> Repo.preload(:apartment)
  end


  def list_apartments_with_floor_count do
    from(a in Apartment,
      left_join: f in assoc(a, :floors),
      group_by: a.id,
      select: %{a | floor_count: count(f.id)}
    )
    |> Repo.all()
  end

  # def list_floors do
  #   Repo.all(Floor)
  # end

  # def list_floors_by_apartment(apartment_id) do
  #   from(f in Floor, where: f.apartment_id == ^apartment_id)
  #   |> Repo.all()
  # end

  @doc """
  Gets a single floor.

  Raises `Ecto.NoResultsError` if the Floor does not exist.

  ## Examples

      iex> get_floor!(123)
      %Floor{}

      iex> get_floor!(456)
      ** (Ecto.NoResultsError)

  """
  def get_floor!(id), do: Repo.get!(Floor, id)

  @doc """
  Creates a floor.

  ## Examples

      iex> create_floor(%{field: value})
      {:ok, %Floor{}}

      iex> create_floor(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  # def create_floor(attrs \\ %{}) do
  #   %Floor{}
  #   |> Floor.changeset(attrs)
  #   |> Repo.insert()
  # end

  # @doc """
  # Updates a floor.

  ## Examples

  #     iex> update_floor(floor, %{field: new_value})
  #     {:ok, %Floor{}}

  #     iex> update_floor(floor, %{field: bad_value})
  #     {:error, %Ecto.Changeset{}}

  # """
  def update_floor(%Floor{} = floor, attrs) do
    floor
    |> Floor.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a floor.

  ## Examples

      iex> delete_floor(floor)
      {:ok, %Floor{}}

      iex> delete_floor(floor)
      {:error, %Ecto.Changeset{}}

  """
  def delete_floor(%Floor{} = floor) do
    Repo.delete(floor)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking floor changes.

  ## Examples

      iex> change_floor(floor)
      %Ecto.Changeset{data: %Floor{}}

  """
  def change_floor(%Floor{} = floor, attrs \\ %{}) do
    Floor.changeset(floor, attrs)
  end
end
