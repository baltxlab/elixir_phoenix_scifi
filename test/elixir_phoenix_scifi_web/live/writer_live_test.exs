defmodule ElixirPhoenixScifiWeb.WriterLiveTest do
  use ElixirPhoenixScifiWeb.ConnCase

  import Phoenix.LiveViewTest
  import ElixirPhoenixScifi.WritersFixtures

  @create_attrs %{name: "some name"}
  @update_attrs %{name: "some updated name"}
  @invalid_attrs %{name: nil}
  defp create_writer(_) do
    writer = writer_fixture()

    %{writer: writer}
  end

  describe "Index" do
    setup [:create_writer]

    test "lists all writers", %{conn: conn, writer: writer} do
      {:ok, _index_live, html} = live(conn, ~p"/writers")

      assert html =~ "Listing Writers"
      assert html =~ writer.name
    end

    test "saves new writer", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/writers")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Writer")
               |> render_click()
               |> follow_redirect(conn, ~p"/writers/new")

      assert render(form_live) =~ "New Writer"

      assert form_live
             |> form("#writer-form", writer: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#writer-form", writer: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/writers")

      html = render(index_live)
      assert html =~ "Writer created successfully"
      assert html =~ "some name"
    end

    test "updates writer in listing", %{conn: conn, writer: writer} do
      {:ok, index_live, _html} = live(conn, ~p"/writers")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#writers-#{writer.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/writers/#{writer}/edit")

      assert render(form_live) =~ "Edit Writer"

      assert form_live
             |> form("#writer-form", writer: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#writer-form", writer: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/writers")

      html = render(index_live)
      assert html =~ "Writer updated successfully"
      assert html =~ "some updated name"
    end

    test "deletes writer in listing", %{conn: conn, writer: writer} do
      {:ok, index_live, _html} = live(conn, ~p"/writers")

      assert index_live |> element("#writers-#{writer.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#writers-#{writer.id}")
    end
  end

  describe "Show" do
    setup [:create_writer]

    test "displays writer", %{conn: conn, writer: writer} do
      {:ok, _show_live, html} = live(conn, ~p"/writers/#{writer}")

      assert html =~ "Show Writer"
      assert html =~ writer.name
    end

    test "updates writer and returns to show", %{conn: conn, writer: writer} do
      {:ok, show_live, _html} = live(conn, ~p"/writers/#{writer}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/writers/#{writer}/edit?return_to=show")

      assert render(form_live) =~ "Edit Writer"

      assert form_live
             |> form("#writer-form", writer: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#writer-form", writer: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/writers/#{writer}")

      html = render(show_live)
      assert html =~ "Writer updated successfully"
      assert html =~ "some updated name"
    end
  end
end
