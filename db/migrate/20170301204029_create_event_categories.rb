class CreateEventCategories < ActiveRecord::Migration[5.0]
  def change
    create_table :event_categories do |t|
      t.string :name
      t.references :edition, foreign_key: true

      t.timestamps
    end
  end
end
