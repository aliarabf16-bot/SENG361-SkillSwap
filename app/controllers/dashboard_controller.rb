class DashboardController < ApplicationController
  def index
    @students_count = Student.count
    @skills_count = Skill.count
    @requests_count = HelpRequest.count
    @sessions_count = LearningSession.count

    @completed_count = LearningSession.where(
      status: "Completed"
    ).count

    @recent_sessions = LearningSession
      .includes(skill: :student, help_request: :student)
      .order(created_at: :desc)
      .limit(5)
  end
end