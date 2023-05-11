class AddIDsToSharedFiles < ActiveRecord::Migration[7.0]
  def change
    add_column :shared_files, :file_ids, :text
  end
end
