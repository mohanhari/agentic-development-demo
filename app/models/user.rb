class User < ApplicationRecord
  has_many :owned_projects, class_name: "Project", foreign_key: :owner_id,
                            inverse_of: :owner, dependent: :restrict_with_error

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end
