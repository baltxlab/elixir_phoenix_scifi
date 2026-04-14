defmodule ElixirPhoenixScifiWeb.BookLive.Index do
  use ElixirPhoenixScifiWeb, :live_view

  alias ElixirPhoenixScifi.Books

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Books
        <.filter_form form={@form}/>
        <:actions>
          <.button variant="primary" navigate={~p"/books/new"}>
            <.icon name="hero-plus" /> New Book
          </.button>
        </:actions>
      </.header>

      <.table
        id="books"
        rows={@streams.books}
        row_click={fn {_id, book} -> JS.navigate(~p"/books/#{book}") end}
      >
        <:col :let={{_id, book}} label="Title">{book.title}</:col>
        <:col :let={{_id, book}} label="Year">{book.year}</:col>
        <:action :let={{_id, book}}>
          <div class="sr-only">
            <.link navigate={~p"/books/#{book}"}>Show</.link>
          </div>
          <.link navigate={~p"/books/#{book}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, book}}>
          <.link
            phx-click={JS.push("delete", value: %{id: book.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  def filter_form(assigns) do
    ~H"""
      <.form for={@form} id="filter-form" phx-change="filter">
        <.input
          field={@form[:q]}
          placeholder="Search..."
          autocomplete="off"
          phx-debounce="1000"
        />
        <.input
          type="select"
          field={@form[:sort_by]}
          prompt="Sort By"
          options={[Title: "title", "Year": "year", "Year newest first": "year_desc"]}
        />
      </.form>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:form, to_form(%{"q"=>"", "sort_by" => "title"}))
     |> assign(:page_title, "Books")
     |> stream(:books, list_books())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    book = Books.get_book!(id)
    {:ok, _} = Books.delete_book(book)

    {:noreply, stream_delete(socket, :books, book)}
  end

  def handle_event("filter", params, socket) do
    socket =
      socket
      |> assign(:form, to_form(params))
      #|> stream(:books, Books.filter_books(params), reset: true)
      |> stream(:books, Books.filter_books(params), reset: true)
    {:noreply, socket}
  end

  defp list_books() do
    Books.list_books()
  end
end
