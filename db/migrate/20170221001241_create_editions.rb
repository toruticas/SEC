class CreateEditions < ActiveRecord::Migration[5.0]
  def change
    create_table :editions do |t|
      t.string :name
      t.integer :edition
      t.datetime :start_at
      t.datetime :end_at
      t.text :address
      t.string :fb_link
      t.string :in_link
      t.string :mail_link
      t.string :eesc_link

      t.timestamps
    end
  end
end
