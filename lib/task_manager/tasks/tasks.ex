defmodule TaskManager.Tasks do
  @moduledoc """
  The Tasks context.
  """

  import Ecto.Query, warn: false
  alias TaskManager.Repo
  alias TaskManager.Tasks.Task

  # 1️⃣ Listar todas las tareas
  def list_tasks do
    Repo.all(Task)
  end

  # 2️⃣ Obtener una tarea por ID (falla si no existe)
  def get_task!(id) do
    Repo.get!(Task, id)
  end

  # 3️⃣ Crear una tarea
  def create_task(attrs \\ %{}) do
    %Task{}
    |> Task.changeset(attrs)
    |> Repo.insert()
  end

  # 4️⃣ Actualizar una tarea
  def update_task(%Task{} = task, attrs) do
    task
    |> Task.changeset(attrs)
    |> Repo.update()
  end

  # 5️⃣ Eliminar una tarea
  def delete_task(%Task{} = task) do
    Repo.delete(task)
  end

  # 6️⃣ Cambios (útil para formularios / validaciones)
  def change_task(%Task{} = task, attrs \\ %{}) do
    Task.changeset(task, attrs)
  end
end
