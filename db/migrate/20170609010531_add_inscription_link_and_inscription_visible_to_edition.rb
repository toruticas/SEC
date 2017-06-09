class AddInscriptionLinkAndInscriptionVisibleToEdition < ActiveRecord::Migration[5.0]
  def change
    add_column :editions, :inscription_link, :string
    add_column :editions, :inscription_visible, :boolean
  end
end
