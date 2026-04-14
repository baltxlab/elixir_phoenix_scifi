defmodule ElixirPhoenixScifi.Writers do
  @moduledoc """
  The Writers context.
  """

  import Ecto.Query, warn: false
  alias ElixirPhoenixScifi.Repo

  alias ElixirPhoenixScifi.Writers.Writer

  @doc """
  Returns the list of writers.

  ## Examples

      iex> list_writers()
      [%Writer{}, ...]

  """
  def list_writers do
    Writer
    |> preload(:country)
    |> order_by(:name)
    |> Repo.all()
  end

  def filter_writers(filter) do
    Writer
    |> search_by(filter["q"])
    |> preload(:country)
    |> order_by(:name)
    |> Repo.all()
  end

  defp search_by(query, q) when q in ["", nil], do: query

  defp search_by(query, q) do
    where(query, [w], like(w.name, ^"%#{q}%"))
  end

  @doc """
  Gets a single writer.

  Raises `Ecto.NoResultsError` if the Writer does not exist.

  ## Examples

      iex> get_writer!(123)
      %Writer{}

      iex> get_writer!(456)
      ** (Ecto.NoResultsError)

  """
  def get_writer!(id), do: Repo.get!(Writer, id) |> Repo.preload([:country, :books])

  def writer_names_and_ids do
    query =
      from w in Writer,
      order_by: :name,
      select: {w.name, w.id}
    Repo.all(query)
  end

  @doc """
  Creates a writer.

  ## Examples

      iex> create_writer(%{field: value})
      {:ok, %Writer{}}

      iex> create_writer(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_writer(attrs) do
    %Writer{}
    |> Writer.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a writer.

  ## Examples

      iex> update_writer(writer, %{field: new_value})
      {:ok, %Writer{}}

      iex> update_writer(writer, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_writer(%Writer{} = writer, attrs) do
    writer
    |> Writer.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a writer.

  ## Examples

      iex> delete_writer(writer)
      {:ok, %Writer{}}

      iex> delete_writer(writer)
      {:error, %Ecto.Changeset{}}

  """
  def delete_writer(%Writer{} = writer) do
    Repo.delete(writer)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking writer changes.

  ## Examples

      iex> change_writer(writer)
      %Ecto.Changeset{data: %Writer{}}

  """
  def change_writer(%Writer{} = writer, attrs \\ %{}) do
    Writer.changeset(writer, attrs)
  end
end
