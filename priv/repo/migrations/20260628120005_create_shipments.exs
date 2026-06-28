defmodule Caduceus.Repo.Migrations.CreateShipments do
  use Ecto.Migration

  def change do
    create table(:shipments) do
      add :tracking_code, :string
      add :destination, :string, null: false, default: "customer"
      add :status, :string, null: false, default: "draft"
      add :delivered_at, :utc_datetime
      add :organization_id, references(:organizations, on_delete: :restrict)
      add :technician_id, references(:technicians, on_delete: :nilify_all)

      timestamps(type: :utc_datetime)
    end

    create index(:shipments, [:organization_id])

    create table(:device_shipments) do
      add :device_id, references(:devices, on_delete: :delete_all), null: false
      add :shipment_id, references(:shipments, on_delete: :delete_all), null: false
    end

    create unique_index(:device_shipments, [:device_id, :shipment_id])
  end
end
