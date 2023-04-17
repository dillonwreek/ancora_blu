class AddFileToMedium < ActiveRecord::Migration[7.0]
  def change
    add_column :media, :file, :string
  end
end
