defmodule Caduceus.Organizations do
  @moduledoc """
  The Organizations (Clientes) context.
  """
  import Ecto.Query, warn: false
  alias Caduceus.Repo
  alias Caduceus.Organizations.Organization

  def list_organizations do
    Repo.all(Organization)
  end

  def get_organization!(id), do: Repo.get!(Organization, id)

  def create_organization(attrs) do
    %Organization{}
    |> Organization.changeset(attrs)
    |> Repo.insert()
  end
end
