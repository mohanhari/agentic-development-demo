class TaskPolicy < ApplicationPolicy
  # Only the project's owner can add or complete its tasks.
  def create? = record.project.owned_by?(user)
  def complete? = record.project.owned_by?(user)
end
