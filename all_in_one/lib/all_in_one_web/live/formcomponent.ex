defmodule FormComponent do
  use AllInOneWeb, :live_component

  alias AllInOne.Context

  def update(assigns, socket) do
    changeset = Context.change_property(assigns.property)

    {:ok,
     socket
     |> assign(assigns)
     |> assign(:form, to_form(changeset))}
  end

  # validate
  def handle_event("validate", %{"property" => property_params}, socket) do
    changeset =
      socket.assigns.property
      |> Context.change_property(property_params)
      |> Map.put(:action, :validate)

    {:noreply, assign(socket, :form, to_form(changeset))}
  end

  # save (new or edit)
  def handle_event("save", %{"property" => property_params}, socket) do
    save_property(socket, socket.assigns.action, property_params)
  end

  defp save_property(socket, :new, params) do
    case Context.create_property(params) do
      {:ok, property} ->
        notify_parent({:saved, property})

        {:noreply,
         socket
         |> put_flash(:info, "Property created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, :form, to_form(changeset))}
    end
  end

  defp save_property(socket, :edit, params) do
    case Context.update_property(socket.assigns.property, params) do
      {:ok, property} ->
        notify_parent({:saved, property})

        {:noreply,
         socket
         |> put_flash(:info, "Property updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, :form, to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})

  # HEEX render function
end
