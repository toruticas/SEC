class Event < ApplicationRecord
  belongs_to :edition
  belongs_to :event_category

  enum category: %i(course talk trip others)

  mount_uploader :image, ImageUploader

  public

  def self.translate(category)
    I18n.t(category, scope: "enums.event.categories")
  end

  def self.human_categories_enum
    self.categories.keys.map.with_index {|category, index| [self.translate(category), :"#{category}"]}
  end
end
