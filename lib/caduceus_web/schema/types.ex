defmodule CaduceusWeb.Schema.Types do
  @moduledoc false
  use Absinthe.Schema.Notation

  alias CaduceusWeb.Resolvers

  @desc "Função que um dispositivo assume em um veículo"
  enum :installation_role do
    value :position, description: "Dispositivo responsável pelas posições (GPS) do veículo"
    value :identifier, description: "Dispositivo responsável pela identificação do motorista"
  end

  @desc "Cliente que recebe equipamentos e possui veículos"
  object :organization do
    field :id, :id
    field :name, :string
    field :document, :string
  end

  @desc "Técnico que instala dispositivos nos veículos"
  object :technician do
    field :id, :id
    field :name, :string
    field :phone, :string
  end

  @desc "Dispositivo de rastreamento"
  object :device do
    field :id, :id
    field :unique_id, :string
    field :sku, :string
    field :model, :string, resolve: fn d, _, _ -> {:ok, d.model && to_string(d.model)} end
    field :status, :string, resolve: fn d, _, _ -> {:ok, d.status && to_string(d.status)} end
  end

  @desc "Veículo de um cliente"
  object :vehicle do
    field :id, :id
    field :plate, :string
    field :brand, :string
    field :model, :string
    field :devices, list_of(:device), resolve: Resolvers.preload(:devices)
    field :installations, list_of(:installation), resolve: Resolvers.preload(:installations)
  end

  @desc "Instalação de um dispositivo em um veículo, em uma função"
  object :installation do
    field :id, :id
    field :role, :installation_role
    field :installed_at, :datetime
    field :device, :device, resolve: Resolvers.preload(:device)
    field :vehicle, :vehicle, resolve: Resolvers.preload(:vehicle)
    field :technician, :technician, resolve: Resolvers.preload(:technician)
  end
end
