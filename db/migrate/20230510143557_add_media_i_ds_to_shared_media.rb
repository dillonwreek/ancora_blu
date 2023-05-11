class AddMediaIDsToSharedMedia < ActiveRecord::Migration[7.0]
  def change
    add_column :shared_media, :media_ids, :text
  end
end
