class CreateInformation < ActiveRecord::Migration[5.0]
  def change
    create_table :information do |t|
      t.string :title
      t.string :image
      t.text :description
      t.boolean :is_main
      t.references :edition, foreign_key: true

      t.timestamps
    end
  end
end
