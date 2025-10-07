defmodule GoogleAuthLiveWeb.PageController do
  use GoogleAuthLiveWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
