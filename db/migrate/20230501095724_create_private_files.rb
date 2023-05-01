class CreatePrivateFiles < ActiveRecord::Migration[7.0]
  def change
    create_table :private_files do |t|
      t.string :filename
      t.integer :size
      t.string :extension
      t.string :file_type
      t.text :description
      t.string :file
      t.string :name_clean
      t.string :owner

      t.timestamps
    end
  end
end
