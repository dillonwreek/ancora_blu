class ResetOwnersInPlaylist < ActiveRecord::Migration[7.0]
  def change
    Playlist.update_all(owners: ["dillonwreek@gmail.com"])
  end
end
