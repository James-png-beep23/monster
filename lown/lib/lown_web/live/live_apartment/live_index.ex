defmodule LownWeb.LiveApartment.Index do
  use LownWeb, :live_view

#   alias Lown.Properties.Apartment
#   alias Lown.Properties.Floor
#   alias Lown.Properties.Unit
    alias Lown.Properties


 @spec mount(any(), any(), Phoenix.LiveView.Socket.t()) :: {:ok, map()}
 def mount(_params, _session, socket) do
  {:ok,
   socket
   |> stream(:apartments, Properties.list_apartments())
   |> assign(:apartment, %Lown.Properties.Apartment{})}
   
end

  @spec handle_params(any(), any(), map()) :: {:noreply, map()}
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Apartments")
    |> assign(:apartment, %Lown.Properties.Apartment{})
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Apartment")
    |> assign(:apartment, %Lown.Properties.Apartment{})
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    apartment = Properties.get_apartment!(id)
    socket
    |> assign(:page_title, "Edit Apartment")
    |> assign(:apartment, apartment)
  end

  def handle_info({LownWeb.ApartmentLive.FormComponent, {:saved, apartments}}, socket) do
    {:noreply, stream_insert(socket, :apartment, apartments)}
  end

  def handle_event("delete", %{"id" => id}, socket) do
    apartment = Properties.get_apartment!(id)
    {:ok, _} = Properties.delete_apartment(apartment)

    {:noreply, stream_delete(socket, :apartments, apartment)}
  end

#   def mount(_params, _session, socket) do
#     {:ok, assign(socket, apartments: Properties.list_apartments())}
#   end

#   def handle_params(_params, _url, socket) do
#   {:noreply,
#    socket
#    |> assign(:apartments, Properties.list_apartments())
#    |> assign(:apartment, %Lown.Properties.Apartment{})}
# end


#   def handle_event("delete", %{"id" => id}, socket) do
#   apartment = Properties.get_apartment!(id)
#   {:ok, _} = Properties.delete_apartment(apartment)

#   {:noreply, assign(socket, apartments: Properties.list_apartments())}
# end

# def handle_event("edit", %{"id" => id}, socket) do
#   apartment = Properties.get_apartment!(id)
#   {:noreply, assign(socket, editing_apartment: apartment)}
# end

# def handle_event("save", %{"apartment" => attrs}, socket) do
#   apartment = socket.assigns.editing_apartment

#   case Properties.update_apartment(apartment, attrs) do
#     {:ok, _updated} ->
#       {:noreply,
#        socket
#        |> assign(:apartments, Properties.list_apartments())
#        |> assign(:editing_apartment, nil)}

#     {:error, changeset} ->
#       {:noreply, assign(socket, editing_changeset: changeset)}
#   end
# end
# def handle_info(:apartment_created, socket) do
#   {:noreply,
#    socket
#    |> assign(:apartments, Properties.list_apartments())
#    |> assign(:apartment, %Lown.Properties.Apartment{})}
# end

# def handle_info(:apartment_updated, socket) do
#   {:noreply,
#    socket
#    |> assign(:apartments, Properties.list_apartments())
#    |> assign(:apartment, %Lown.Properties.Apartment{})}
# end
end
