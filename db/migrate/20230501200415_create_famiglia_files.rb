class CreateFamigliaFiles < ActiveRecord::Migration[7.0]
  def change
    create_table :famiglia_files do |t|
      t.string :name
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
