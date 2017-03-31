class Article < ApplicationRecord
  mount_uploader :avatar, ImageUploader
end
