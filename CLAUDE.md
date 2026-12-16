# Acme Projects

Rails 8 JSON API at the repo root, React + TypeScript app in `frontend/`.

## Stack
- Rails API in `app/` · SQLite · Pundit · RSpec + FactoryBot
- React 19 + TS in `frontend/` · React Query · Vitest + Testing Library

## Commands
- `bin/rspec spec/path/to_spec.rb`: one spec file (full suite: `bin/rspec`)
- `cd frontend && npm test -- src/components/X.test.tsx`: one test file
- `bin/rubocop -A` · `cd frontend && npm run lint && npm run typecheck`
- `bin/dev` starts Rails on :3000 and Vite on :5173

## Conventions
- Controllers: find → authorize → service → serializer. Follow `Api::TasksController#complete`.
- Business logic in `app/services`, JSON shape in `app/serializers`.
- Every endpoint calls `authorize` (`verify_authorized` fails the request otherwise).
- React: server state through hooks in `frontend/src/api/`; after a mutation, invalidate `projectKeys.all` (see `useCompleteTask`).
- Every new endpoint gets a request spec; every UI change gets a Testing Library test.
- Never hand-edit `db/schema.rb`: write a migration and run `bin/rails db:migrate`.
- Ask before adding a gem or npm package.

## Demo-only
- Auth is a fake `X-User-Id` header (Asha = 1, Ben = 2). Don't build real auth.
