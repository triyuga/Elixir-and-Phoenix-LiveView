defmodule HelloLive.Catalog.Product do
  use Ecto.Schema
  import Ecto.Changeset

  schema "products" do
    field :name, :string
    field :price, :decimal
    field :in_stock, :boolean, default: false

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(product, attrs) do
    product
    |> cast(attrs, [:name, :price, :in_stock])
    |> validate_required([:name, :price, :in_stock])
  end
end
