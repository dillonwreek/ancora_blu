class AddOpToPlaylists < ActiveRecord::Migration[7.0]
  def change
    add_column :playlists, :op, :string
  end
end
