defmodule New4Web.ApartmentLive.Index do
  use New4Web, :live_view

  alias New4.Context
  alias New4.Context.Apartment

  @impl true
  def mount(_params, _session, socket) do
    {:ok, stream(socket, :apartments, Context.list_apartments())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit Apartment")
    |> assign(:apartment, Context.get_apartment!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Apartment")
    |> assign(:apartment, %Apartment{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Apartments")
    |> assign(:apartment, nil)
  end

  @impl true
  def handle_info({New4Web.ApartmentLive.FormComponent, {:saved, apartment}}, socket) do
    {:noreply, stream_insert(socket, :apartments, apartment)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    apartment = Context.get_apartment!(id)
    {:ok, _} = Context.delete_apartment(apartment)

    {:noreply, stream_delete(socket, :apartments, apartment)}
  end
end
