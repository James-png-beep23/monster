defmodule CheiWeb.PropaLiveTest do
  use CheiWeb.ConnCase

  import Phoenix.LiveViewTest
  import Chei.ContextFixtures

  @create_attrs %{name: "some name"}
  @update_attrs %{name: "some updated name"}
  @invalid_attrs %{name: nil}

  defp create_propa(_) do
    propa = propa_fixture()
    %{propa: propa}
  end

  describe "Index" do
    setup [:create_propa]

    test "lists all propas", %{conn: conn, propa: propa} do
      {:ok, _index_live, html} = live(conn, ~p"/propas")

      assert html =~ "Listing Propas"
      assert html =~ propa.name
    end

    test "saves new propa", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/propas")

      assert index_live |> element("a", "New Propa") |> render_click() =~
               "New Propa"

      assert_patch(index_live, ~p"/propas/new")

      assert index_live
             |> form("#propa-form", propa: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#propa-form", propa: @create_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/propas")

      html = render(index_live)
      assert html =~ "Propa created successfully"
      assert html =~ "some name"
    end

    test "updates propa in listing", %{conn: conn, propa: propa} do
      {:ok, index_live, _html} = live(conn, ~p"/propas")

      assert index_live |> element("#propas-#{propa.id} a", "Edit") |> render_click() =~
               "Edit Propa"

      assert_patch(index_live, ~p"/propas/#{propa}/edit")

      assert index_live
             |> form("#propa-form", propa: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#propa-form", propa: @update_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/propas")

      html = render(index_live)
      assert html =~ "Propa updated successfully"
      assert html =~ "some updated name"
    end

    test "deletes propa in listing", %{conn: conn, propa: propa} do
      {:ok, index_live, _html} = live(conn, ~p"/propas")

      assert index_live |> element("#propas-#{propa.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#propas-#{propa.id}")
    end
  end

  describe "Show" do
    setup [:create_propa]

    test "displays propa", %{conn: conn, propa: propa} do
      {:ok, _show_live, html} = live(conn, ~p"/propas/#{propa}")

      assert html =~ "Show Propa"
      assert html =~ propa.name
    end

    test "updates propa within modal", %{conn: conn, propa: propa} do
      {:ok, show_live, _html} = live(conn, ~p"/propas/#{propa}")

      assert show_live |> element("a", "Edit") |> render_click() =~
               "Edit Propa"

      assert_patch(show_live, ~p"/propas/#{propa}/show/edit")

      assert show_live
             |> form("#propa-form", propa: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert show_live
             |> form("#propa-form", propa: @update_attrs)
             |> render_submit()

      assert_patch(show_live, ~p"/propas/#{propa}")

      html = render(show_live)
      assert html =~ "Propa updated successfully"
      assert html =~ "some updated name"
    end
  end
end
