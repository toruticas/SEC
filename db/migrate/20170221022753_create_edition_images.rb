class CreateEditionImages < ActiveRecord::Migration[5.0]
  def change
    create_table :edition_images do |t|
      t.string :image
      t.references :edition, foreign_key: true

      t.timestamps
    end
  end
end
