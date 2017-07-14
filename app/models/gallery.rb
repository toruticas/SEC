class Gallery < ApplicationRecord
  belongs_to :edition

  mount_uploader :image, ImageUploader

  before_save :update_image_attributes

  private

  def update_image_attributes
    if image.present? && image_changed?
      self.width, self.height = `identify -format "%wx%h" #{self.image.path}`.split(/x/)
      # self.width, self.height = ::MiniMagick::Image.open(self.image)[:dimensions]
  #     # self.content_type = image.file.content_type
  #     self.file_size = image.file.size
    end
  end

  # process :store_dimensions
  #
  # private
  #
  # def store_dimensions
  #   if file && model
  #   end
  # end
end
