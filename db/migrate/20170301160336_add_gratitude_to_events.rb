class AddGratitudeToEvents < ActiveRecord::Migration[5.0]
  def change
    add_column :events, :gratitude, :text
  end
end
