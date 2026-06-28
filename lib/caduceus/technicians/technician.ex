defmodule Caduceus.Technicians.Technician do
  @moduledoc """
  A Técnico: the field person who installs a device on a vehicle.
  """
  use Ecto.Schema
  import Ecto.Changeset

  schema "technicians" do
    field :name, :string
    field :phone, :string
    field :document, :string

    timestamps(type: :utc_datetime)
  end

  def changeset(technician, attrs) do
    technician
    |> cast(attrs, [:name, :phone, :document])
    |> validate_required([:name])
  end
end
