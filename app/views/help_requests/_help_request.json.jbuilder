json.extract! help_request, :id, :student_id, :topic, :description, :status, :created_at, :updated_at
json.url help_request_url(help_request, format: :json)
