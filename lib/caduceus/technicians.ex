defmodule Caduceus.Technicians do
  @moduledoc """
  The Technicians (Técnicos) context.
  """
  import Ecto.Query, warn: false
  alias Caduceus.Repo
  alias Caduceus.Technicians.Technician

  def list_technicians do
    Repo.all(Technician)
  end

  def get_technician!(id), do: Repo.get!(Technician, id)

  def create_technician(attrs) do
    %Technician{}
    |> Technician.changeset(attrs)
    |> Repo.insert()
  end
end
