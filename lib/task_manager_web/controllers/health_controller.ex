defmodule TaskManagerWeb.HealthController do
  use TaskManagerWeb, :controller

  def index(conn, _params) do
    json(conn, %{name: "Basilio", email: "basilio@gmail.com"})
  end
end
