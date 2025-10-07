defmodule GoogleAuthLive.Accounts do
  alias GoogleAuthLive.Repo
  alias GoogleAuthLive.Accounts.User

  def get_or_create_user(%{email: email} = attrs) do
    case Repo.get_by(User, email: email) do
      nil ->
        %User{}
        |> User.changeset(attrs)
        |> Repo.insert!()

      user ->
        user
    end
  end
end
