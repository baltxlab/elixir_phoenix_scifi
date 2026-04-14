defmodule ElixirPhoenixScifi.CountriesFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `ElixirPhoenixScifi.Countries` context.
  """

  @doc """
  Generate a unique country name.
  """
  def unique_country_name, do: "some name#{System.unique_integer([:positive])}"

  @doc """
  Generate a country.
  """
  def country_fixture(attrs \\ %{}) do
    {:ok, country} =
      attrs
      |> Enum.into(%{
        name: unique_country_name()
      })
      |> ElixirPhoenixScifi.Countries.create_country()

    country
  end
end
