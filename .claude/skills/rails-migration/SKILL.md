---
name: rails-migration
description: Use when adding or changing database tables, columns or indexes in the Rails app.
---

# Adding a Rails migration

1. Generate it: `bin/rails g migration <DescriptiveName>` (for example `AddArchivedAtToProjects`).
2. Make it reversible: prefer `change` with `add_column`, `add_index`, `add_reference`.
3. Index every foreign key, and any column you will filter on (`archived_at`, `status`).
4. Big tables: add the column as nullable first, backfill in a job (see `examples/backfill_job.rb`), then add `NOT NULL` in a later migration.
5. Run `bin/rails db:migrate`, then `bin/rspec` for the affected models and requests.
6. Commit the migration and the regenerated `db/schema.rb` together. Never edit `db/schema.rb` by hand.

Add a scope to the model for the new column when it changes what "normal" records are, for example `scope :active, -> { where(archived_at: nil) }`.
