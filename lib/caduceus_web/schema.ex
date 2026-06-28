defmodule CaduceusWeb.Schema do
  @moduledoc """
  The Caduceus GraphQL schema (Hermes V2 style).
  """
  use Absinthe.Schema

  import_types Absinthe.Type.Custom
  import_types CaduceusWeb.Schema.Types

  alias CaduceusWeb.Resolvers

  query do
    @desc "Lista os veículos"
    field :vehicles, list_of(:vehicle), resolve: &Resolvers.list_vehicles/3

    @desc "Busca um veículo pelo id"
    field :vehicle, :vehicle do
      arg :id, non_null(:id)
      resolve &Resolvers.get_vehicle/3
    end

    @desc "Lista dispositivos, opcionalmente filtrando por status"
    field :devices, list_of(:device) do
      arg :status, :string
      resolve &Resolvers.list_devices/3
    end

    @desc "Lista os técnicos"
    field :technicians, list_of(:technician), resolve: &Resolvers.list_technicians/3

    @desc "Lista os clientes"
    field :organizations, list_of(:organization), resolve: &Resolvers.list_organizations/3
  end

  mutation do
    @desc "Instala um dispositivo em um veículo, em uma função"
    field :install_device, :installation do
      arg :vehicle_id, non_null(:id)
      arg :device_id, non_null(:id)
      arg :technician_id, non_null(:id)
      arg :role, non_null(:installation_role)
      resolve &Resolvers.install_device/3
    end
  end
end
