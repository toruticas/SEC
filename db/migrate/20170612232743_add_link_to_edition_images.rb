class AddLinkToEditionImages < ActiveRecord::Migration[5.0]
  def change
    add_column :edition_images, :link, :string
  end
end
