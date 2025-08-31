defmodule HelloLive.CatalogFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `HelloLive.Catalog` context.
  """

  @doc """
  Generate a product.
  """
  def product_fixture(attrs \\ %{}) do
    {:ok, product} =
      attrs
      |> Enum.into(%{
        in_stock: true,
        name: "some name",
        price: "120.5"
      })
      |> HelloLive.Catalog.create_product()

    product
  end
end
