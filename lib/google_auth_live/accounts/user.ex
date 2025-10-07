defmodule GoogleAuthLive.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :name, :string
    field :email, :string
    field :avatar, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(user, attrs) do
  user
  |> cast(attrs, [:name, :email, :avatar])
  |> validate_required([:email])
  |> unique_constraint(:email)
end
end
