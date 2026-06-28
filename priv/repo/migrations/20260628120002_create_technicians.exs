defmodule Caduceus.Repo.Migrations.CreateTechnicians do
  use Ecto.Migration

  def change do
    create table(:technicians) do
      add :name, :string, null: false
      add :phone, :string
      add :document, :string

      timestamps(type: :utc_datetime)
    end
  end
end
