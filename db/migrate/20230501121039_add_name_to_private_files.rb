class AddNameToPrivateFiles < ActiveRecord::Migration[7.0]
  def change
    add_column :private_files, :name, :string
  end
end
