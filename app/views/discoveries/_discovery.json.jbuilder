json.extract! discovery, :id, :name, :description, :street_address, :district, :city, :country, :latitude, :longitude, :user_id, :created_at, :updated_at
json.url discovery_url(discovery, format: :json)
