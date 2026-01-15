defmodule TaskManagerWeb.RootController do
  use TaskManagerWeb, :controller

  def index(conn, _params) do
    json(conn, %{
      status: "ok",
      service: "task_manager",
      message: "API running"
    })
  end
end
