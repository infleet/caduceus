defmodule Caduceus.Devices do
  @moduledoc """
  The Devices (Dispositivos) context.
  """
  import Ecto.Query, warn: false
  alias Caduceus.Repo
  alias Caduceus.Devices.Device

  def list_devices(opts \\ []) do
    Device
    |> filter_by_status(opts[:status])
    |> Repo.all()
  end

  def get_device!(id), do: Repo.get!(Device, id)

  def create_device(attrs) do
    %Device{}
    |> Device.changeset(attrs)
    |> Repo.insert()
  end

  defp filter_by_status(query, nil), do: query
  defp filter_by_status(query, status), do: where(query, [d], d.status == ^status)
end
