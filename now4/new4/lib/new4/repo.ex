defmodule New4.Repo do
  use Ecto.Repo,
    otp_app: :new4,
    adapter: Ecto.Adapters.Postgres
end
