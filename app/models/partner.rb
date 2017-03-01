class Partner < ApplicationRecord
  belongs_to :edition

  mount_uploader :logo, ImageUploader
end
