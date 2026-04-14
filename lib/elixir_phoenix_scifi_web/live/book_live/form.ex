defmodule ElixirPhoenixScifiWeb.BookLive.Form do
  use ElixirPhoenixScifiWeb, :live_view

  alias ElixirPhoenixScifi.Books
  alias ElixirPhoenixScifi.Books.Book
  alias ElixirPhoenixScifi.Writers

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
      </.header>

      <.form for={@form} id="book-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:title]} type="text" label="Title" />
        <.input field={@form[:year]} type="number" label="Year" />


        <div id="authors" phx-hook="SortableInputsFor" class="space-y-2 mb-4">
          <.inputs_for :let={b_writer} field={@form[:books_writers]}>
            <div class="flex space-x-2 drag-item">
              <label>
                <.input
                  type="select"
                  field={b_writer[:writer_id]}
                  placeholder="Writer"
                  options={@writer_options}
                />
              </label>
            </div>
          </.inputs_for>
          <label class="block cursor-pointer">
            <.icon name="hero-plus-circle" />add more
          </label>
        </div>

        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Book</.button>
          <.button navigate={return_path(@return_to, @book)}>Cancel</.button>
        </footer>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    {:ok,
     socket
     |> assign(:form_writer, to_form(%{:writer_id=>""}))
     |> assign(:writer_options, Writers.writer_names_and_ids())
     |> assign(:return_to, return_to(params["return_to"]))
     |> apply_action(socket.assigns.live_action, params)}
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  defp apply_action(socket, :edit, %{"id" => id}) do
    book = Books.get_book!(id)

    socket
    |> assign(:page_title, "Edit Book")
    |> assign(:book, book)
    |> assign(:form, to_form(Books.change_book(book)))
  end

  defp apply_action(socket, :new, _params) do
    book = %Book{}

    socket
    |> assign(:page_title, "New Book")
    |> assign(:book, book)
    |> assign(:form, to_form(Books.change_book(book)))
  end

  @impl true
  def handle_event("validate", %{"book" => book_params}, socket) do
    changeset = Books.change_book(socket.assigns.book, book_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("add-writer", _, socket) do
    # IO.inspect(book_params, pretty: true)
    IO.puts "=> ADD WRITER"
    {:noreply, socket}
  end

  def handle_event("save", %{"book" => book_params}, socket) do
    save_book(socket, socket.assigns.live_action, book_params)
  end

  defp save_book(socket, :edit, book_params) do
    case Books.update_book(socket.assigns.book, book_params) do
      {:ok, book} ->
        {:noreply,
         socket
         |> put_flash(:info, "Book updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, book))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_book(socket, :new, book_params) do
    case Books.create_book(book_params) do
      {:ok, book} ->
        {:noreply,
         socket
         |> put_flash(:info, "Book created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, book))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _book), do: ~p"/books"
  defp return_path("show", book), do: ~p"/books/#{book}"
end
