defmodule ElixirPhoenixScifiWeb.WriterLive.Form do
  use ElixirPhoenixScifiWeb, :live_view

  alias ElixirPhoenixScifi.Writers
  alias ElixirPhoenixScifi.Writers.Writer
  alias ElixirPhoenixScifi.Countries

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
      </.header>

      <.form for={@form} id="writer-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:name]} type="text" label="Name" />

        <.input
          type="select"
          field={@form[:country_id]}
          placeholder="Country"
          options={@country_options}
        />
        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Writer</.button>
          <.button navigate={return_path(@return_to, @writer)}>Cancel</.button>
        </footer>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    socket =
      socket
      |> assign(:country_options, Countries.country_names_and_ids())
      |> assign(:return_to, return_to(params["return_to"]))
      |> apply_action(socket.assigns.live_action, params)

    {:ok, socket}
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  defp apply_action(socket, :edit, %{"id" => id}) do
    writer = Writers.get_writer!(id)

    socket
    |> assign(:page_title, "Edit Writer")
    |> assign(:writer, writer)
    |> assign(:form, to_form(Writers.change_writer(writer)))
  end

  defp apply_action(socket, :new, _params) do
    writer = %Writer{}

    socket
    |> assign(:page_title, "New Writer")
    |> assign(:writer, writer)
    |> assign(:form, to_form(Writers.change_writer(writer)))
  end

  @impl true
  def handle_event("validate", %{"writer" => writer_params}, socket) do
    changeset = Writers.change_writer(socket.assigns.writer, writer_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"writer" => writer_params}, socket) do
    save_writer(socket, socket.assigns.live_action, writer_params)
  end

  defp save_writer(socket, :edit, writer_params) do
    case Writers.update_writer(socket.assigns.writer, writer_params) do
      {:ok, writer} ->
        {:noreply,
         socket
         |> put_flash(:info, "Writer updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, writer))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_writer(socket, :new, writer_params) do
    case Writers.create_writer(writer_params) do
      {:ok, writer} ->
        {:noreply,
         socket
         |> put_flash(:info, "Writer created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, writer))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _writer), do: ~p"/writers"
  defp return_path("show", writer), do: ~p"/writers/#{writer}"
end
