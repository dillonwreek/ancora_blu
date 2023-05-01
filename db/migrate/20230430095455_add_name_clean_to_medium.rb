class AddNameCleanToMedium < ActiveRecord::Migration[7.0]
  def change
    add_column :media, :name_clean, :text
  end
end
