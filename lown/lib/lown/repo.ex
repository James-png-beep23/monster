defmodule Lown.Repo do
  use Ecto.Repo,
    otp_app: :lown,
    adapter: Ecto.Adapters.Postgres
end
