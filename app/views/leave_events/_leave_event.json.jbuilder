json.extract! leave_event, :id, :name, :description, :leave_type, :created_at, :updated_at
json.url leave_event_url(leave_event, format: :json)
