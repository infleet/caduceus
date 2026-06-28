defmodule Caduceus.Repo.Migrations.CreateDevices do
  use Ecto.Migration

  def change do
    create table(:devices) do
      add :unique_id, :string, null: false
      add :sku, :string
      add :model, :string, null: false
      add :status, :string, null: false, default: "ready_to_install"
      add :installed_at, :utc_datetime
      add :organization_id, references(:organizations, on_delete: :restrict)
      add :vehicle_id, references(:vehicles, on_delete: :nilify_all)
      add :technician_id, references(:technicians, on_delete: :nilify_all)

      timestamps(type: :utc_datetime)
    end

    create unique_index(:devices, [:unique_id])
    create unique_index(:devices, [:sku])
    create index(:devices, [:organization_id])
    create index(:devices, [:vehicle_id])
  end
end
