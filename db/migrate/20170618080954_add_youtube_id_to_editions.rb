class AddYoutubeIdToEditions < ActiveRecord::Migration[5.0]
  def change
    add_column :editions, :youtube_id, :string
  end
end
