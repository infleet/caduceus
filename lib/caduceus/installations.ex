defmodule Caduceus.Installations do
  @moduledoc """
  The Installations (Instalações) context.

  Installing a device records an `Installation` for a `(vehicle, device, role)` and transitions the
  device to `:active`, stamping the vehicle and the técnico that performed it.
  """
  import Ecto.Query, warn: false
  alias Ecto.Multi
  alias Caduceus.Repo
  alias Caduceus.Devices.Device
  alias Caduceus.Installations.Installation

  @doc """
  Lists every installation recorded for a vehicle.
  """
  def list_installations_for_vehicle(vehicle_id) do
    Installation
    |> where([i], i.vehicle_id == ^vehicle_id)
    |> Repo.all()
  end

  @doc """
  Installs a device on a vehicle in the given role.

  Expects a map with `:vehicle_id`, `:device_id`, `:technician_id` and `:role`. Records the
  installation and moves the device to `:active`.
  """
  def install_device(attrs) do
    attrs = normalize(attrs)
    now = DateTime.utc_now() |> DateTime.truncate(:second)
    device = Repo.get!(Device, attrs.device_id)

    installation_attrs = %{
      role: attrs.role,
      vehicle_id: attrs.vehicle_id,
      device_id: attrs.device_id,
      technician_id: attrs.technician_id,
      installed_at: now
    }

    Multi.new()
    |> Multi.insert(:installation, Installation.changeset(%Installation{}, installation_attrs))
    |> Multi.update(
      :device,
      Device.install_changeset(device, %{
        vehicle_id: attrs.vehicle_id,
        technician_id: attrs.technician_id,
        installed_at: now,
        status: :active
      })
    )
    |> Repo.transaction()
    |> case do
      {:ok, %{installation: installation}} -> {:ok, installation}
      {:error, _step, changeset, _changes} -> {:error, changeset}
    end
  end

  defp normalize(attrs) do
    %{
      vehicle_id: fetch(attrs, :vehicle_id),
      device_id: fetch(attrs, :device_id),
      technician_id: fetch(attrs, :technician_id),
      role: fetch(attrs, :role)
    }
  end

  defp fetch(attrs, key), do: Map.get(attrs, key) || Map.get(attrs, to_string(key))
end
