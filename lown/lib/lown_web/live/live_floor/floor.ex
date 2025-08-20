defmodule LownWeb.LiveFloor.Floor do
  use LownWeb, :live_view

  alias Lown.Properties

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:floors, Properties.list_floors())
     |> assign(:apartment, %Lown.Properties.Apartment{})}
  end

  @impl true
  def handle_params(params, _uri, socket) do
    {:noreply, apply_action(socket, socket.assign.action, params)}
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Floors")
    |> assign(:floor, %Lown.Properties.Floor{})
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Floor")
    |> assign(:floor, %Lown.Properties.Floor{})
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    floor = Properties.get_floor!(id)
    socket
    |> assign(:page_title, "Edit Floor")
    |> assign(:floor, floor)
  end

  def handle_info({LownWeb.LiveFloor.FormComponent, {:saved, floor}}, socket) do
    {:noreply, stream_insert(socket, :floors, floor)}
  end
end
