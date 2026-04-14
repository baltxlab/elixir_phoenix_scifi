defmodule ElixirPhoenixScifi.BooksWriters.BookWriter do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key false
  schema "books_writers" do
    belongs_to :book, ElixirPhoenixScifi.Books.Book
    belongs_to :writer, ElixirPhoenixScifi.Writers.Writer
  end

  @doc false
  def changeset(book_writer, attrs) do
    book_writer
    |> cast(attrs, [:book_id, :writer_id])
    |> validate_required([:book_id, :writer_id])
  end
end
