defmodule Caduceus.Repo.Migrations.CreateVehicles do
  use Ecto.Migration

  def change do
    create table(:vehicles) do
      add :plate, :string, null: false
      add :brand, :string
      add :model, :string
      add :organization_id, references(:organizations, on_delete: :restrict), null: false

      timestamps(type: :utc_datetime)
    end

    create index(:vehicles, [:organization_id])
    create unique_index(:vehicles, [:organization_id, :plate])
  end
end
