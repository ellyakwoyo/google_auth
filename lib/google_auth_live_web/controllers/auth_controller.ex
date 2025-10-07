defmodule GoogleAuthApiWeb.AuthController do
  use GoogleAuthLiveWeb, :controller
  plug Ueberauth

  alias Ueberauth.Strategy.Helpers
  alias GoogleAuthLive.Accounts

  # Step 1: Redirect to Google
  def request(conn, _params) do
    redirect(conn, external: Helpers.callback_url(conn))
  end

  # Step 2: Handle Google callback (successful login)
  def callback(%{assigns: %{ueberauth_auth: auth}} = conn, _params) do
    user_attrs = %{
      name: auth.info.name,
      email: auth.info.email,
      avatar: auth.info.image
    }

    user = Accounts.get_or_create_user(user_attrs)

    json(conn, %{
      message: "Login successful",
      user: user
    })
  end

  # Step 3: Handle failure
  def callback(%{assigns: %{ueberauth_failure: _fails}} = conn, _params) do
    conn
    |> put_status(:unauthorized)
    |> json(%{error: "Authentication failed"})
  end
end
