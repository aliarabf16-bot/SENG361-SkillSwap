json.extract! learning_session, :id, :skill_id, :help_request_id, :scheduled_at, :status, :created_at, :updated_at
json.url learning_session_url(learning_session, format: :json)
