# Phoenix Task Manager API

Simple REST API built with Elixir and Phoenix.

## Tech stack
- Elixir
- Phoenix
- PostgreSQL
- Ecto

## Features
- CRUD for tasks
- JSON API
- Proper separation of concerns using contexts

## How to run locally

```bash
mix deps.get
mix ecto.create
mix ecto.migrate
mix phx.server

API available at:
http://localhost:4000/api/tasks
