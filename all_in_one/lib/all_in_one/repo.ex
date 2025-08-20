defmodule AllInOne.Repo do
  use Ecto.Repo,
    otp_app: :all_in_one,
    adapter: Ecto.Adapters.Postgres
end
