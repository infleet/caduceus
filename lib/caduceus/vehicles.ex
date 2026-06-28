defmodule Caduceus.Vehicles do
  @moduledoc """
  The Vehicles (Veículos) context.
  """
  import Ecto.Query, warn: false
  alias Caduceus.Repo
  alias Caduceus.Vehicles.Vehicle

  def list_vehicles do
    Repo.all(Vehicle)
  end

  def get_vehicle!(id), do: Repo.get!(Vehicle, id)

  def create_vehicle(attrs) do
    %Vehicle{}
    |> Vehicle.changeset(attrs)
    |> Repo.insert()
  end
end
