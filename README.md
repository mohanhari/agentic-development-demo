# Acme Projects

A small projects-and-tasks app used to demo agentic development.

- **Backend:** Rails 8 JSON API (repo root), SQLite, Pundit, RSpec
- **Frontend:** React + TypeScript (`frontend/`), React Query, Vitest + Testing Library

## Setup

Needs Ruby 3.2+, Node 20+ and SQLite.

```sh
bin/setup   # gems, database, demo data, npm packages
bin/dev     # Rails on :3000, React on http://localhost:5173
```

Use the "Acting as" menu to switch between Asha (owns two projects) and Ben (owns one). Only a project's owner can complete its tasks.

## Tests

```sh
bin/rspec
cd frontend && npm test
```

## API

| Method | Path | What it does |
|---|---|---|
| GET | `/api/projects` | List projects with open task counts |
| GET | `/api/projects/:id` | One project with its tasks |
| POST | `/api/projects` | Create a project you own |
| GET | `/api/projects/:project_id/tasks` | List a project's tasks |
| POST | `/api/projects/:project_id/tasks` | Add a task (owner only) |
| PATCH | `/api/tasks/:id/complete` | Complete a task (owner only) |

Every request needs an `X-User-Id` header. This fake auth is for the demo only.
