defmodule ElixirPhoenixScifiWeb.BookLive.Show do
  use ElixirPhoenixScifiWeb, :live_view

  alias ElixirPhoenixScifi.Books

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        <h2 class="font-xl">{@book.title}, {@book.year}</h2>
        <:actions>
          <.button navigate={~p"/books"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/books/#{@book}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit book
          </.button>
        </:actions>
      </.header>
      <section class="mt-4">
        <h4>by</h4>
        <ul class="writers">
          <li :for={writer <- @book.writers}>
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
     |> assign(:page_title, "Show Book")
     |> assign(:book, Books.get_book!(id))}
  end
end
