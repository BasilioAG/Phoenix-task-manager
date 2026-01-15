defmodule TaskManagerWeb.TaskController do
  use TaskManagerWeb, :controller

  alias TaskManager.Tasks
  alias TaskManager.Tasks.Task

  # GET /api/tasks
  def index(conn, _params) do
    tasks = Tasks.list_tasks()
    json(conn, tasks)
  end

  # GET /api/tasks/:id
  def show(conn, %{"id" => id}) do
    task = Tasks.get_task!(id)
    json(conn, task)
  end

  # POST /api/tasks
  def create(conn, params) do
    case Tasks.create_task(params) do
      {:ok, task} ->
        conn
        |> put_status(:created)
        |> json(task)

      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: translate_errors(changeset)})
    end
  end

  # PUT /api/tasks/:id
  def update(conn, %{"id" => id} = params) do
    task = Tasks.get_task!(id)

    case Tasks.update_task(task, params) do
      {:ok, task} ->
        json(conn, task)

      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: translate_errors(changeset)})
    end
  end

  # DELETE /api/tasks/:id
  def delete(conn, %{"id" => id}) do
    task = Tasks.get_task!(id)
    {:ok, _task} = Tasks.delete_task(task)

    send_resp(conn, :no_content, "")
  end

  defp translate_errors(changeset) do
    Ecto.Changeset.traverse_errors(changeset, fn {msg, _opts} -> msg end)
  end
end
