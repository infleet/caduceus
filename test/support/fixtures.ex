defmodule Caduceus.Fixtures do
  @moduledoc """
  Helpers to build domain records in tests.
  """
  alias Caduceus.{Organizations, Technicians, Vehicles, Devices}

  def organization_fixture(attrs \\ %{}) do
    {:ok, organization} =
      attrs |> Enum.into(%{name: "Cliente Teste"}) |> Organizations.create_organization()

    organization
  end

  def technician_fixture(attrs \\ %{}) do
    {:ok, technician} =
      attrs |> Enum.into(%{name: "Técnico Teste"}) |> Technicians.create_technician()

    technician
  end

  def vehicle_fixture(attrs \\ %{}) do
    organization = attrs[:organization] || organization_fixture()

    {:ok, vehicle} =
      attrs
      |> Map.drop([:organization])
      |> Enum.into(%{plate: "ABC1D23", organization_id: organization.id})
      |> Vehicles.create_vehicle()

    vehicle
  end

  def device_fixture(attrs \\ %{}) do
    organization = attrs[:organization] || organization_fixture()

    {:ok, device} =
      attrs
      |> Map.drop([:organization])
      |> Enum.into(%{
        unique_id: "IMEI#{System.unique_integer([:positive])}",
        model: :crx3_mini,
        status: :ready_to_install,
        organization_id: organization.id
      })
      |> Devices.create_device()

    device
  end
end
