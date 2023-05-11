class CreateSharedFiles < ActiveRecord::Migration[7.0]
  def change
    create_table :shared_files do |t|
      t.timestamps
    end
  end
end
