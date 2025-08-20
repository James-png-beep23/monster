defmodule Now2.Repo do
  use Ecto.Repo,
    otp_app: :now2,
    adapter: Ecto.Adapters.Postgres
end
