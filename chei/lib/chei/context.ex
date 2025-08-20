defmodule Chei.Context do
  @moduledoc """
  The Context context.
  """

  import Ecto.Query, warn: false
  alias Chei.Repo

  alias Chei.Context.Propa

  @doc """
  Returns the list of propas.

  ## Examples

      iex> list_propas()
      [%Propa{}, ...]

  """
  def list_propas do
    Repo.all(Propa)
  end

  @doc """
  Gets a single propa.

  Raises `Ecto.NoResultsError` if the Propa does not exist.

  ## Examples

      iex> get_propa!(123)
      %Propa{}

      iex> get_propa!(456)
      ** (Ecto.NoResultsError)

  """
  def get_propa!(id), do: Repo.get!(Propa, id)

  @doc """
  Creates a propa.

  ## Examples

      iex> create_propa(%{field: value})
      {:ok, %Propa{}}

      iex> create_propa(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_propa(attrs \\ %{}) do
    %Propa{}
    |> Propa.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a propa.

  ## Examples

      iex> update_propa(propa, %{field: new_value})
      {:ok, %Propa{}}

      iex> update_propa(propa, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_propa(%Propa{} = propa, attrs) do
    propa
    |> Propa.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a propa.

  ## Examples

      iex> delete_propa(propa)
      {:ok, %Propa{}}

      iex> delete_propa(propa)
      {:error, %Ecto.Changeset{}}

  """
  def delete_propa(%Propa{} = propa) do
    Repo.delete(propa)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking propa changes.

  ## Examples

      iex> change_propa(propa)
      %Ecto.Changeset{data: %Propa{}}

  """
  def change_propa(%Propa{} = propa, attrs \\ %{}) do
    Propa.changeset(propa, attrs)
  end
end
