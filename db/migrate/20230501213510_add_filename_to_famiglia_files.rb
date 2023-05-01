class AddFilenameToFamigliaFiles < ActiveRecord::Migration[7.0]
  def change
    add_column :famiglia_files, :filename, :string
  end
end
