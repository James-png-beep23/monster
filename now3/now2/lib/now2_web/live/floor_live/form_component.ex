defmodule Now2Web.FloorLive.FormComponent do
  use Now2Web, :live_component

  alias Now2.Content
  alias Now2.Context


  @impl true
  def update(%{floor: floor} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Content.change_floor(floor))
     end)
     |> assign(:apartments, Context.list_apartments())}
  end

  @impl true
  def handle_event("validate", %{"floor" => floor_params}, socket) do
    changeset = Content.change_floor(socket.assigns.floor, floor_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"floor" => floor_params}, socket) do
    IO.inspect(floor_params, label: ">>> SAVE EVENT RECEIVED")
    save_floor(socket, socket.assigns.action, floor_params)
  end

  defp save_floor(socket, :edit, floor_params) do
    case Content.update_floor(socket.assigns.floor, floor_params) do
      {:ok, floor} ->
        notify_parent({:saved, floor})

        {:noreply,
         socket
         |> put_flash(:info, "Floor updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_floor(socket, :new, floor_params) do
    _params = floor_params |> Jason.encode!() |> Jason.decode!(keys: :atoms) |> IO.inspect(label: ">>> FLOOR PARAMS")

    case Content.create_floor(floor_params) do
      {:ok, floor} ->
        IO.inspect(floor, label: ">>> NEW FLOOR CREATED")
        notify_parent({:saved, floor})

        {:noreply,
         socket
         |> put_flash(:info, "Floor created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
