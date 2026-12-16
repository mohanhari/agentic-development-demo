# Example: backfill a new column in batches, outside the migration.
class BackfillProjectStatusJob < ApplicationJob
  queue_as :default

  def perform
    Project.where(status: nil).in_batches(of: 1_000) do |batch|
      batch.update_all(status: "active")
    end
  end
end
