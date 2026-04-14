defmodule ElixirPhoenixScifi.Writers.Writer do
  use Ecto.Schema
  import Ecto.Changeset

  schema "writers" do
    field :name, :string

    many_to_many :books, ElixirPhoenixScifi.Books.Book,
      join_through: "books_writers",
      on_replace: :delete

    belongs_to :country, ElixirPhoenixScifi.Countries.Country

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(writer, attrs) do
    writer
    |> cast(attrs, [:name, :country_id])
    |> validate_required([:name, :country_id])
    |> unique_constraint(:name)
    |> validate_length(:name, min: 3)
    |> assoc_constraint(:country)
  end
end
