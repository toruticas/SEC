class AddHeightAndWidthToGallery < ActiveRecord::Migration[5.0]
  def change
    add_column :galleries, :height, :string
    add_column :galleries, :width, :string
  end
end
