defmodule Caduceus.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      CaduceusWeb.Telemetry,
      Caduceus.Repo,
      {DNSCluster, query: Application.get_env(:caduceus, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Caduceus.PubSub},
      # Start a worker by calling: Caduceus.Worker.start_link(arg)
      # {Caduceus.Worker, arg},
      # Start to serve requests, typically the last entry
      CaduceusWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Caduceus.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    CaduceusWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
