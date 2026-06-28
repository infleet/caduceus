# Seeds para o desafio Caduceus.
#
# Rode com: mix run priv/repo/seeds.exs  (ou via `mix ecto.setup`)
#
# Deixa o cenário pronto para instalar dispositivos: um cliente, um técnico, um veículo e alguns
# dispositivos já entregues e prontos para instalar. Nenhuma instalação é criada.

alias Caduceus.{Organizations, Technicians, Vehicles, Devices, Shipments}

{:ok, org} =
  Organizations.create_organization(%{name: "Transportadora Andorinha", document: "12.345.678/0001-90"})

{:ok, tech} =
  Technicians.create_technician(%{name: "Marcos Pereira", phone: "+55 11 99999-0000", document: "123.456.789-00"})

{:ok, vehicle} =
  Vehicles.create_vehicle(%{plate: "RDX1A23", brand: "Volvo", model: "FH 540", organization_id: org.id})

{:ok, device_a} =
  Devices.create_device(%{
    unique_id: "350612070000001",
    sku: "CRX3-0001",
    model: :crx3_mini,
    status: :ready_to_install,
    organization_id: org.id
  })

{:ok, device_b} =
  Devices.create_device(%{
    unique_id: "350612070000002",
    sku: "FMB-0002",
    model: :fmb125,
    status: :ready_to_install,
    organization_id: org.id
  })

{:ok, device_c} =
  Devices.create_device(%{
    unique_id: "350612070000003",
    sku: "JC4-0003",
    model: :jc400,
    status: :ready_to_install,
    organization_id: org.id
  })

{:ok, _shipment} =
  Shipments.create_shipment(
    %{
      tracking_code: "BR123456789BR",
      destination: :customer,
      status: :delivered,
      delivered_at: DateTime.utc_now() |> DateTime.truncate(:second),
      organization_id: org.id
    },
    [device_a, device_b, device_c]
  )

IO.puts("""

Seeds carregados.

  Cliente:      ##{org.id}  #{org.name}
  Técnico:      ##{tech.id}  #{tech.name}
  Veículo:      ##{vehicle.id}  placa #{vehicle.plate}
  Dispositivos prontos para instalar:
    ##{device_a.id}  IMEI #{device_a.unique_id}
    ##{device_b.id}  IMEI #{device_b.unique_id}
    ##{device_c.id}  IMEI #{device_c.unique_id}

GraphiQL: http://localhost:4000/v1/graphql/ui
""")
