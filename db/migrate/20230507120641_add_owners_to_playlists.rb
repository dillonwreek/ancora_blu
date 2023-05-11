class AddOwnersToPlaylists < ActiveRecord::Migration[7.0]
  def change
    add_column :playlists, :owners, :text, default: [].to_yaml
  end
end
