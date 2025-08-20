defmodule CheiWeb.PropaLive.Show do
  use CheiWeb, :live_view

  alias Chei.Context

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def handle_params(%{"id" => id}, _, socket) do
    {:noreply,
     socket
     |> assign(:page_title, page_title(socket.assigns.live_action))
     |> assign(:propa, Context.get_propa!(id))}
  end

  defp page_title(:show), do: "Show Propa"
  defp page_title(:edit), do: "Edit Propa"
end
