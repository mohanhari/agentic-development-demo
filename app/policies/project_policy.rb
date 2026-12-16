class ProjectPolicy < ApplicationPolicy
  # Everyone in the (demo) company can see every project.
  def index? = true
  def show? = true
  def create? = true

  # Only the owner can change a project.
  def update? = record.owned_by?(user)
  def archive? = record.owned_by?(user)

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.all
    end
  end
end
