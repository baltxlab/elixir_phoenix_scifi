defmodule ElixirPhoenixScifi.Repo.Migrations.CreateBooksWriters do
  use Ecto.Migration

  def change do
    create table(:books_writers, primary_key: false) do
      add :book_id, references(:books, on_delete: :delete_all), primary_key: true
      add :writer_id, references(:writers, on_delete: :delete_all), primary_key: true
    end

    create unique_index(:books_writers, [:book_id, :writer_id])
  end
end
