defmodule CheiWeb.PropaLive.FormComponent do
  use CheiWeb, :live_component

  alias Chei.Context

  
  @impl true
  def update(%{propa: propa} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Context.change_propa(propa))
     end)}
  end

  @impl true
  def handle_event("validate", %{"propa" => propa_params}, socket) do
    changeset = Context.change_propa(socket.assigns.propa, propa_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"propa" => propa_params}, socket) do
    save_propa(socket, socket.assigns.action, propa_params)
  end

  defp save_propa(socket, :edit, propa_params) do
    case Context.update_propa(socket.assigns.propa, propa_params) do
      {:ok, propa} ->
        notify_parent({:saved, propa})

        {:noreply,
         socket
         |> put_flash(:info, "Propa updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_propa(socket, :new, propa_params) do
    case Context.create_propa(propa_params) do
      {:ok, propa} ->
        notify_parent({:saved, propa})

        {:noreply,
         socket
         |> put_flash(:info, "Propa created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
