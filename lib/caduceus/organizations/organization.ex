defmodule Caduceus.Organizations.Organization do
  @moduledoc """
  A Cliente: the organization that receives equipment and owns vehicles.
  """
  use Ecto.Schema
  import Ecto.Changeset

  schema "organizations" do
    field :name, :string
    field :document, :string

    has_many :vehicles, Caduceus.Vehicles.Vehicle
    has_many :devices, Caduceus.Devices.Device
    has_many :shipments, Caduceus.Shipments.Shipment

    timestamps(type: :utc_datetime)
  end

  def changeset(organization, attrs) do
    organization
    |> cast(attrs, [:name, :document])
    |> validate_required([:name])
  end
end
