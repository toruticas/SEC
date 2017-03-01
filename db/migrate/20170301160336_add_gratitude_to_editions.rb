class AddGratitudeToEditions < ActiveRecord::Migration[5.0]
  def change
    add_column :editions, :gratitude, :text
  end
end
