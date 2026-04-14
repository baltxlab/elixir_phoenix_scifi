defmodule ElixirPhoenixScifi.Repo.Migrations.CreateWriters do
  use Ecto.Migration

  def change do
    create table(:writers) do
      add :name, :string
      add :country_id, references(:countries, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create unique_index(:writers, [:name])
    create index(:writers, [:country_id])
  end
end
