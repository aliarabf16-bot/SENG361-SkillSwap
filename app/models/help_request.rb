class HelpRequest < ApplicationRecord
  belongs_to :student

  has_many :learning_sessions, dependent: :restrict_with_error

  attribute :status, :string, default: "Open"

  validates :topic, presence: true
  validates :description, presence: true

  validates :status, inclusion: {
    in: ["Open", "Matched", "Completed"]
  }
end