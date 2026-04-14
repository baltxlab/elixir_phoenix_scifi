defmodule ElixirPhoenixScifiWeb.CountryLive.Show do
  use ElixirPhoenixScifiWeb, :live_view

  alias ElixirPhoenixScifi.Countries

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Country {@country.id}
        <:actions>
          <.button navigate={~p"/countries"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/countries/#{@country}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit country
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Name">{@country.name}</:item>
      </.list>
      <section class="mt-8">
        <h4>Writers</h4>
        <ul class="writers">
          <li :for={writer <- @country.writers}>
            <.link navigate={~p"/writers/#{writer}"}>
              {writer.name}
            </.link>
          </li>
        </ul>
      </section>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Country")
     |> assign(:country, Countries.get_country_with_writers!(id))}
  end
end
