class AddTokenToSharedMedia < ActiveRecord::Migration[7.0]
  def change
    add_column :shared_media, :token, :string, unique: true
  end
end
