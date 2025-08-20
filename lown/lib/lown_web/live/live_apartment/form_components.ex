defmodule LownWeb.ApartmentLive.FormComponent do
  use LownWeb, :live_component

  alias Lown.Properties
  # alias Lown.Properties.Apartment

#   def mount(socket) do
#     {:ok, socket}
#   end

#  def update(%{apartment: apartment} = assigns, socket) do
#   changeset = Properties.change_apartment(apartment)

#   {:ok,
#    socket
#    |> assign(assigns)
#    |> assign(:form, to_form(changeset))}
# end


#  def handle_event("validate", %{"apartment" => params}, socket) do
#   changeset =
#     socket.assigns.editing_apartment
#     |> Properties.change_apartment(params)
#     |> Map.put(:action, :validate)

#   {:noreply, assign(socket, :changeset, changeset)}
# end

#   def handle_event("save", %{"apartment" => params}, socket) do
#   case socket.assigns.editing_apartment do
#     %Apartment{id: _id} = apt ->
#       case Properties.update_apartment(apt, params) do
#         {:ok, _apartment} ->
#           send(self(), :apartment_updated)
#           {:noreply, socket}

#         {:error, changeset} ->
#           {:noreply, assign(socket, :changeset, changeset)}
#       end

#     _ ->
#       case Properties.create_apartment(params) do
#         {:ok, _apartment} ->
#           send(self(), :apartment_created)
#           {:noreply, socket}

#         {:error, changeset} ->
#           {:noreply, assign(socket, :changeset, changeset)}
#       end
#   end
# end
# end

# defmodule CheckerWeb.ItemLive.FormComponent do
#   use CheckerWeb, :live_component

#   alias Checker.Properties


  @impl true
  def update(%{apartment: apartment} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Properties.change_apartment(apartment))
     end)}
  end

  @impl true
  @spec handle_event(<<_::32, _::_*32>>, map(), any()) :: {:noreply, any()}
  def handle_event("validate", %{"apartment" => apartment_params}, socket) do
    changeset = Properties.change_apartment(socket.assigns.apartment, apartment_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  

  def handle_event("save", %{"apartment" => apartment_params}, socket) do
    save_item(socket, socket.assigns.action, apartment_params)
  end

  defp save_item(socket, :edit, apartment_params) do
    case Properties.update_apartment(socket.assigns.apartment, apartment_params) do
      {:ok, apartment} ->
        notify_parent({:saved, apartment})

        {:noreply,
         socket
         |> put_flash(:info, "Item updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_item(socket, :new, apartment_params) do
    case Properties.create_apartment(apartment_params) do
      {:ok, apartment} ->
        notify_parent({:saved, apartment})

        {:noreply,
         socket
         |> put_flash(:info, "Item created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
