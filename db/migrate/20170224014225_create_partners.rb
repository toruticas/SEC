class CreatePartners < ActiveRecord::Migration[5.0]
  def change
    create_table :partners do |t|
      t.string :name
      t.string :logo
      t.string :link
      t.text :description
      t.integer :rowsize
      t.integer :colsize
      t.integer :edition_id

      t.timestamps
    end
  end
end
