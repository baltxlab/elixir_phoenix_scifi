defmodule ElixirPhoenixScifi.Repo do
  use Ecto.Repo,
    otp_app: :elixir_phoenix_scifi,
    adapter: Ecto.Adapters.SQLite3
end
