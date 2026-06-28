defmodule CaduceusWeb.Router do
  use CaduceusWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/v1" do
    pipe_through :api

    if Application.compile_env(:caduceus, :dev_routes) do
      forward "/graphql/ui", Absinthe.Plug.GraphiQL,
        schema: CaduceusWeb.Schema,
        interface: :playground
    end

    forward "/graphql", Absinthe.Plug, schema: CaduceusWeb.Schema
  end
end
