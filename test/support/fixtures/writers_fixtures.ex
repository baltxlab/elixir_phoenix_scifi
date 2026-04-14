defmodule ElixirPhoenixScifi.WritersFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `ElixirPhoenixScifi.Writers` context.
  """

  @doc """
  Generate a unique writer name.
  """
  def unique_writer_name, do: "some name#{System.unique_integer([:positive])}"

  @doc """
  Generate a writer.
  """
  def writer_fixture(attrs \\ %{}) do
    {:ok, writer} =
      attrs
      |> Enum.into(%{
        name: unique_writer_name()
      })
      |> ElixirPhoenixScifi.Writers.create_writer()

    writer
  end
end
