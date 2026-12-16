class Project < ApplicationRecord
  belongs_to :owner, class_name: "User", inverse_of: :owned_projects
  has_many :tasks, dependent: :destroy

  validates :name, presence: true

  scope :active, -> { where(archived_at: nil) }

  def archived?
    archived_at.present?
  end

  def owned_by?(user)
    user.present? && owner_id == user.id
  end
end
