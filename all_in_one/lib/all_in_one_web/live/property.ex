defmodule Property do
  use AllInOneWeb, :live_view

  alias AllInOne.Context
  alias AllInOne.Property

  def mount(_params, _session, socket) do
    socket =
      socket
      |> stream(:properties, Context.list_properties())
      |> assign(:page_title, "Properties")
      |> assign(:live_action, :index)

    {:ok, socket}
  end

@impl true
def handle_params(params, _url, socket) do
  socket = apply_action(socket, socket.assigns.live_action, params)
  {:noreply, socket}
end

defp apply_action(socket, :edit, %{"id" => id}) do
  property = Context.get_property!(id)

  socket
  |> assign(:page_title, "Edit Property")
  |> assign(:property, property)
end

defp apply_action(socket, :new, _params) do
  socket
  |> assign(:page_title, "New Property")
  |> assign(:property, %Property{})
end

defp apply_action(socket, :index, _params) do
  socket
  |> assign(:page_title, "Listing Properties")
  |> assign(:property, nil)
end


  def handle_info({AllInOneWeb.Live.FormComponent, {:saved, property}}, socket) do
    {:noreply, stream_insert(socket, :properties, property)}
  end

  def handle_event("delete", %{"id" => id}, socket) do
    property = Context.get_property!(id)
    {:ok, _} = Context.delete_property(property)

    {:noreply, stream_delete(socket, :properties, property)}
  end
end
