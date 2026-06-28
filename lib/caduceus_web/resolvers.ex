defmodule CaduceusWeb.Resolvers do
  @moduledoc """
  GraphQL resolvers. These are thin: they delegate to the domain contexts and translate results into
  GraphQL shapes. Business rules belong in the contexts, not here.
  """
  alias Caduceus.{Vehicles, Devices, Technicians, Organizations, Installations}
  alias Caduceus.Repo

  def list_vehicles(_parent, _args, _res), do: {:ok, Vehicles.list_vehicles()}

  def get_vehicle(_parent, %{id: id}, _res), do: {:ok, Vehicles.get_vehicle!(id)}

  def list_devices(_parent, args, _res) do
    opts =
      case args do
        %{status: status} when is_binary(status) -> [status: status]
        _ -> []
      end

    {:ok, Devices.list_devices(opts)}
  end

  def list_technicians(_parent, _args, _res), do: {:ok, Technicians.list_technicians()}

  def list_organizations(_parent, _args, _res), do: {:ok, Organizations.list_organizations()}

  def install_device(_parent, args, _res) do
    case Installations.install_device(args) do
      {:ok, installation} -> {:ok, installation}
      {:error, %Ecto.Changeset{} = changeset} -> {:error, changeset_errors(changeset)}
    end
  end

  @doc """
  Builds a resolver that preloads and returns an association of the parent struct.
  """
  def preload(field) do
    fn parent, _args, _res ->
      {:ok, parent |> Repo.preload(field) |> Map.get(field)}
    end
  end

  defp changeset_errors(changeset) do
    changeset
    |> Ecto.Changeset.traverse_errors(fn {msg, opts} ->
      Enum.reduce(opts, msg, fn {key, value}, acc ->
        String.replace(acc, "%{#{key}}", to_string(value))
      end)
    end)
    |> Enum.map(fn {field, messages} -> "#{field}: #{Enum.join(messages, ", ")}" end)
  end
end
