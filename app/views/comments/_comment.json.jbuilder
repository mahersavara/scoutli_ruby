json.extract! comment, :id, :body, :user_id, :discovery_id, :created_at, :updated_at
json.url comment_url(comment, format: :json)
