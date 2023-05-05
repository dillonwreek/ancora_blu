class RenamePlaylistsMediaToMediaPlaylists < ActiveRecord::Migration[7.0]
  def change
    rename_table :playlists_media, :media_playlists
  end
end
