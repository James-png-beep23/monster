defmodule Now2Web.FloorLive.Index do
  use Now2Web, :live_view

  alias Now2.Content
  alias Now2.Content.Floor

  @impl true
  def mount(_params, _session, socket) do
    {:ok, stream(socket, :floors, Content.list_floors())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit Floor")
    |> assign(:floor, Content.get_floor!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Floor")
    |> assign(:floor, %Floor{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Floors")
    |> assign(:floor, nil)
  end

  @impl true
  def handle_info({Now2Web.FloorLive.FormComponent, {:saved, floor}}, socket) do
    {:noreply, stream_insert(socket, :floors, floor)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    floor = Content.get_floor!(id)
    {:ok, _} = Content.delete_floor(floor)

    {:noreply, stream_delete(socket, :floors, floor)}
  end
end
