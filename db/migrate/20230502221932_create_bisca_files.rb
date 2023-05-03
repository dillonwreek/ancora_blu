class CreateBiscaFiles < ActiveRecord::Migration[7.0]
  def change
    create_table :bisca_files do |t|
      t.string :name
      t.string :filename
      t.integer :size
      t.string :extension
      t.string :file_type
      t.text :description
      t.string :file
      t.string :name_clean

      t.timestamps
    end
  end
end
