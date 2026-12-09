class Skill < ApplicationRecord
  belongs_to :student

  has_many :learning_sessions, dependent: :restrict_with_error

  validates :name, presence: true, length: { maximum: 100 }
  validates :description, presence: true
end