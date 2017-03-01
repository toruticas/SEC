json.extract!(
  edition, :id, :name, :edition, :start_at, :end_at, :address, :fb_link, :in_link, :mail_link,
  :eesc_link, :created_at, :updated_at
)
json.url edition_url(edition, format: :json)
