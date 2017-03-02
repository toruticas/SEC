json.extract!(
  event, :id, :name, :image, :brief, :description, :start_at, :end_at, :edition_id, :event_category_id, :created_at,
  :updated_at
)
json.url event_url(event, format: :json)
