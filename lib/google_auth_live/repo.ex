defmodule GoogleAuthLive.Repo do
  use Ecto.Repo,
    otp_app: :google_auth_live,
    adapter: Ecto.Adapters.Postgres
end
