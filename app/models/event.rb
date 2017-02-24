class Event < ApplicationRecord
  has_many :event_images
  has_many :partners
end
