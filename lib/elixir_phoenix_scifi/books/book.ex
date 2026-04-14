defmodule ElixirPhoenixScifi.Books.Book do
  use Ecto.Schema
  import Ecto.Changeset

  schema "books" do
    field :title, :string
    field :year, :integer

    many_to_many :writers, ElixirPhoenixScifi.Writers.Writer,
      join_through: "books_writers",
      on_replace: :delete

    has_many :books_writers, ElixirPhoenixScifi.BooksWriters.BookWriter, on_replace: :delete

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(book, attrs) do
    book
    |> cast(attrs, [:title, :year])
    |> validate_required([:title, :year])
    |> put_assoc(:writers, attrs[:writers] || [])
  end
end
