defmodule Now2Web.FloorLive.Show do
  use Now2Web, :live_view

  alias Now2.Content

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def handle_params(%{"id" => id}, _, socket) do
    {:noreply,
     socket
     |> assign(:page_title, page_title(socket.assigns.live_action))
     |> assign(:floor, Content.get_floor!(id))}
  end

  defp page_title(:show), do: "Show Floor"
  defp page_title(:edit), do: "Edit Floor"
end
