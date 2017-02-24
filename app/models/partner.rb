class Partner < ApplicationRecord
  belongs_to :event

  mount_uploader :logo, ImageUploader
end
