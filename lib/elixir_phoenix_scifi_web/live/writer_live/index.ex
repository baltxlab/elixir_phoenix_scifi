defmodule ElixirPhoenixScifiWeb.WriterLive.Index do
  use ElixirPhoenixScifiWeb, :live_view

  alias ElixirPhoenixScifi.Writers

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Writers
        <.filter_form form={@form}/>
        <:actions>
          <.button variant="primary" navigate={~p"/writers/new"}>
            <.icon name="hero-plus" /> New Writer
          </.button>
        </:actions>
      </.header>

      <.table
        id="writers"
        rows={@streams.writers}
        row_click={fn {_id, writer} -> JS.navigate(~p"/writers/#{writer}") end}
      >
        <:col :let={{_id, writer}} label="Name">{writer.name}</:col>
        <:col :let={{_id, writer}} label="Country">{writer.country.name}</:col>
        <:action :let={{_id, writer}}>
          <div class="sr-only">
            <.link navigate={~p"/writers/#{writer}"}>Show</.link>
          </div>
          <.link navigate={~p"/writers/#{writer}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, writer}}>
          <.link
            phx-click={JS.push("delete", value: %{id: writer.id}) |> hide("##{id}")}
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
      </.form>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:form, to_form(%{"q"=>""}))
     |> assign(:page_title, "Writers")
     |> stream(:writers, list_writers())}
  end


  def handle_event("filter", params, socket) do
    socket =
      socket
      |> assign(:form, to_form(params))
      |> stream(:writers, Writers.filter_writers(params), reset: true)
    {:noreply, socket}
  end


  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    writer = Writers.get_writer!(id)
    {:ok, _} = Writers.delete_writer(writer)

    {:noreply, stream_delete(socket, :writers, writer)}
  end

  defp list_writers() do
    Writers.list_writers()
  end
end
