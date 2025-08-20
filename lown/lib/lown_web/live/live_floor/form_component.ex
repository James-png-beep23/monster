defmodule LownWeb.LiveFloor.FormComponent do
  use LownWeb, :live_component

  alias Lown.Properties


  def update(%{floor: floor} = assigns, socket) do
    changeset = Properties.change_floor(floor)
    socket =
     socket
     |> assign(assigns)
     |> assign(:form, to_form(changeset))

    {:ok, socket}
  end

  def handle_event("validate", %{"floor" => params}, socket) do
    changeset =
      socket.assigns.editing_apartment
      |> Properties.change_apartment(params)
      |> Map.put(:action, :validate)

    {:noreply, assign(socket, :changeset, changeset)}

  end

  def handle_event("save", %{"floor" => params}, socket) do
    save_floor(socket, socket.assigns.action, params)

  end

  defp save_floor(socket, :edit, params) do
    floor = socket.assigns.floor

    case Properties.update_floor(floor, params) do
      {:ok, floor} ->
        send(self(), {:saved, floor})
        {:noreply, socket}

      {:error, changeset} ->
        {:noreply, assign(socket, :changeset, changeset)}
    end
  end
  defp save_floor(socket, :new, params) do
    case Properties.create_floor(params) do
      {:ok, floor} ->
        send(self(), {:saved, floor})
        {:noreply, socket}

      {:error, changeset} ->
        {:noreply, assign(socket, :changeset, changeset)}
    end
  end

  end
