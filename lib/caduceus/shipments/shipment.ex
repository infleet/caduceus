defmodule Caduceus.Shipments.Shipment do
  @moduledoc """
  An Envio: the record of equipment being sent to a client (or technician) ahead of installation.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @destinations [:customer, :technician]
  @statuses [:draft, :sent, :delivered]

  schema "shipments" do
    field :tracking_code, :string
    field :destination, Ecto.Enum, values: @destinations, default: :customer
    field :status, Ecto.Enum, values: @statuses, default: :draft
    field :delivered_at, :utc_datetime

    belongs_to :organization, Caduceus.Organizations.Organization
    belongs_to :technician, Caduceus.Technicians.Technician

    many_to_many :devices, Caduceus.Devices.Device,
      join_through: "device_shipments",
      on_replace: :delete

    timestamps(type: :utc_datetime)
  end

  def changeset(shipment, attrs) do
    shipment
    |> cast(attrs, [:tracking_code, :destination, :status, :delivered_at, :organization_id, :technician_id])
    |> validate_required([:destination, :status])
  end
end
