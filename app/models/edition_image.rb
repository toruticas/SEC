class EditionImage < ApplicationRecord
  belongs_to :edition

  mount_uploader :image, ImageUploader
end
