defmodule HelloLive.Repo.Migrations.CreateProducts do
  use Ecto.Migration

  def change do
    create table(:products) do
      add :name, :string
      add :price, :decimal
      add :in_stock, :boolean, default: false, null: false

      timestamps(type: :utc_datetime)
    end
  end
end
