defmodule Caduceus.Devices.Device do
  @moduledoc """
  A Dispositivo: tracking hardware identified by IMEI (`unique_id`), shipped to a client and then
  installed on a vehicle.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @models [:crx3_mini, :fmb125, :jc400]
  @statuses [:ready_to_install, :active, :uninstalled, :lost]

  schema "devices" do
    field :unique_id, :string
    field :sku, :string
    field :model, Ecto.Enum, values: @models
    field :status, Ecto.Enum, values: @statuses, default: :ready_to_install
    field :installed_at, :utc_datetime

    belongs_to :organization, Caduceus.Organizations.Organization
    belongs_to :vehicle, Caduceus.Vehicles.Vehicle
    belongs_to :technician, Caduceus.Technicians.Technician

    timestamps(type: :utc_datetime)
  end

  def changeset(device, attrs) do
    device
    |> cast(attrs, [
      :unique_id,
      :sku,
      :model,
      :status,
      :installed_at,
      :organization_id,
      :vehicle_id,
      :technician_id
    ])
    |> validate_required([:unique_id, :model])
    |> unique_constraint(:unique_id)
    |> unique_constraint(:sku)
  end

  @doc """
  Transition applied when a device is installed onto a vehicle.
  """
  def install_changeset(device, attrs) do
    device
    |> cast(attrs, [:vehicle_id, :technician_id, :installed_at, :status])
    |> validate_required([:vehicle_id, :technician_id, :installed_at])
  end
end
