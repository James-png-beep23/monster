defmodule CheiWeb.PropaLive.Index do
  use CheiWeb, :live_view

  alias Chei.Context
  alias Chei.Context.Propa

  @impl true
  def mount(_params, _session, socket) do
    {:ok, stream(socket, :propas, Context.list_propas())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit Propa")
    |> assign(:propa, Context.get_propa!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Propa")
    |> assign(:propa, %Propa{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Propas")
    |> assign(:propa, nil)
  end

  @impl true
  def handle_info({CheiWeb.PropaLive.FormComponent, {:saved, propa}}, socket) do
    {:noreply, stream_insert(socket, :propas, propa)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    propa = Context.get_propa!(id)
    {:ok, _} = Context.delete_propa(propa)

    {:noreply, stream_delete(socket, :propas, propa)}
  end
end
