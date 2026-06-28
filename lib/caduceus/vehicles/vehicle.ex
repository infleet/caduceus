defmodule Caduceus.Vehicles.Vehicle do
  @moduledoc """
  A Veículo: a vehicle belonging to a client, onto which devices are installed.
  """
  use Ecto.Schema
  import Ecto.Changeset

  schema "vehicles" do
    field :plate, :string
    field :brand, :string
    field :model, :string

    belongs_to :organization, Caduceus.Organizations.Organization
    has_many :devices, Caduceus.Devices.Device
    has_many :installations, Caduceus.Installations.Installation

    timestamps(type: :utc_datetime)
  end

  def changeset(vehicle, attrs) do
    vehicle
    |> cast(attrs, [:plate, :brand, :model, :organization_id])
    |> validate_required([:plate, :organization_id])
    |> unique_constraint([:organization_id, :plate])
  end
end
