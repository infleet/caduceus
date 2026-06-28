defmodule Caduceus.Repo.Migrations.CreateInstallations do
  use Ecto.Migration

  def change do
    create table(:installations) do
      add :role, :string, null: false
      add :installed_at, :utc_datetime, null: false
      add :vehicle_id, references(:vehicles, on_delete: :restrict), null: false
      add :device_id, references(:devices, on_delete: :restrict), null: false
      add :technician_id, references(:technicians, on_delete: :restrict), null: false

      timestamps(type: :utc_datetime)
    end

    create index(:installations, [:vehicle_id])
    create index(:installations, [:device_id])
    create index(:installations, [:technician_id])
  end
end
