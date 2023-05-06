class DropModelTables < ActiveRecord::Migration[7.0]
  def change
    drop_table :bisca_files
    drop_table :private_files
    drop_table :famiglia_files
  end
end
