class Task < ApplicationRecord
  belongs_to :project
  belongs_to :completed_by, class_name: "User", optional: true

  validates :title, presence: true

  scope :incomplete, -> { where(completed_at: nil) }
  scope :completed, -> { where.not(completed_at: nil) }

  def completed?
    completed_at.present?
  end
end
