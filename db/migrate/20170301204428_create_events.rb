class CreateEvents < ActiveRecord::Migration[5.0]
  def change
    create_table :events do |t|
      t.string :name
      t.string :image
      t.string :brief
      t.text :description
      t.datetime :start_at
      t.datetime :end_at
      t.references :edition, foreign_key: true
      t.references :event_category, foreign_key: true

      t.timestamps
    end
  end
end
