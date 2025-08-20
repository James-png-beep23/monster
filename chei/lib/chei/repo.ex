defmodule Chei.Repo do
  use Ecto.Repo,
    otp_app: :chei,
    adapter: Ecto.Adapters.Postgres
end
