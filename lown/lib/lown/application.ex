defmodule Lown.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      LownWeb.Telemetry,
      Lown.Repo,
      {DNSCluster, query: Application.get_env(:lown, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Lown.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: Lown.Finch},
      # Start a worker by calling: Lown.Worker.start_link(arg)
      # {Lown.Worker, arg},
      # Start to serve requests, typically the last entry
      LownWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Lown.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    LownWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
