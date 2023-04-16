class CreateAssets < ActiveRecord::Migration[7.0]
  def change
    create_table :assets do |t|
      t.string :filename
      t.integer :size
      t.string :extension
      t.string :file_type

      t.timestamps
    end
  end
end
