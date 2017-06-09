class Edition < ApplicationRecord
  has_many :edition_images
  has_many :partners
  has_many :information
  has_many :event_categories
  has_many :events
  has_many :gallery

  mount_uploader :partners_banner, ImageUploader
end
