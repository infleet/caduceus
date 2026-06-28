defmodule Caduceus.VehiclesTest do
  use Caduceus.DataCase, async: true

  import Caduceus.Fixtures

  alias Caduceus.Vehicles

  describe "create_vehicle/1" do
    test "cria um veículo" do
      org = organization_fixture()

      assert {:ok, vehicle} =
               Vehicles.create_vehicle(%{plate: "RDX1A23", organization_id: org.id})

      assert vehicle.plate == "RDX1A23"
    end
  end
end
