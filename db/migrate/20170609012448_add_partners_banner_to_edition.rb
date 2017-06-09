class AddPartnersBannerToEdition < ActiveRecord::Migration[5.0]
  def change
    add_column :editions, :partners_banner, :string
  end
end
