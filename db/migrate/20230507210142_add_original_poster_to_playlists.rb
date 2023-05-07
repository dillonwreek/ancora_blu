class AddOriginalPosterToPlaylists < ActiveRecord::Migration[7.0]
  def change
    add_column :playlists, :original_poster, :string
  end
end
