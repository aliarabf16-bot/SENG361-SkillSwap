class LearningSession < ApplicationRecord
  belongs_to :skill
  belongs_to :help_request

  attribute :status, :string, default: "Scheduled"

  validates :scheduled_at, presence: true

  validates :status, inclusion: {
    in: ["Scheduled", "Completed", "Cancelled"]
  }

  validate :different_students
  validate :matching_topic

  after_save :sync_request_status
  after_destroy :sync_request_status

  private

  def different_students
    if skill && help_request &&
       skill.student_id == help_request.student_id
      errors.add(:base, "Students cannot teach themselves.")
    end
  end

  def matching_topic
    if skill && help_request &&
       skill.name.to_s.strip.downcase !=
       help_request.topic.to_s.strip.downcase
      errors.add(:base, "Skill must match the requested topic.")
    end
  end

  def sync_request_status
    ids = [help_request_id, saved_change_to_help_request_id&.first]

    ids.compact.uniq.each do |id|
      request = HelpRequest.find_by(id: id)
      next unless request

      sessions = request.learning_sessions

      new_status =
        if sessions.exists?(status: "Completed")
          "Completed"
        elsif sessions.exists?(status: "Scheduled")
          "Matched"
        else
          "Open"
        end

      request.update!(status: new_status)
    end
  end
end