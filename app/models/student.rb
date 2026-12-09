class Student < ApplicationRecord
  has_many :skills, dependent: :restrict_with_error
  has_many :help_requests, dependent: :restrict_with_error

  validates :name, presence: true, length: { maximum: 100 }

  validates :email, presence: true,
                    uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
end