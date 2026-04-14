defmodule ElixirPhoenixScifiWeb.WriterLive.Show do
  use ElixirPhoenixScifiWeb, :live_view

  alias ElixirPhoenixScifi.Writers

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        <h2>{@writer.name}, {@writer.country.name}</h2>
        <:actions>
          <.button navigate={~p"/writers"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/writers/#{@writer}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit writer
          </.button>
        </:actions>
      </.header>

      <section class="mt-4">
        <h4>Titles:</h4>
        <ul class="books">
          <li :for={book <- @writer.books}>
            <.link navigate={~p"/writers/#{book}"}>
              {book.title}, {book.year}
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
     |> assign(:page_title, "Show Writer")
     |> assign(:writer, Writers.get_writer!(id))}
  end
end
