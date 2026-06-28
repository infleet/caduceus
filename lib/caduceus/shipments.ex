defmodule Caduceus.Shipments do
  @moduledoc """
  The Shipments (Envios) context. Seed-only background in this reduced app: it sets the scene for
  installation but has no behavior beyond listing.
  """
  import Ecto.Query, warn: false
  alias Caduceus.Repo
  alias Caduceus.Shipments.Shipment

  def list_shipments do
    Repo.all(Shipment)
  end

  def get_shipment!(id), do: Repo.get!(Shipment, id)

  def create_shipment(attrs, devices \\ []) do
    %Shipment{}
    |> Shipment.changeset(attrs)
    |> Ecto.Changeset.put_assoc(:devices, devices)
    |> Repo.insert()
  end
end
