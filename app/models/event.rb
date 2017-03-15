class Event < ApplicationRecord
  belongs_to :edition
  belongs_to :event_category

  mount_uploader :image, ImageUploader
end
