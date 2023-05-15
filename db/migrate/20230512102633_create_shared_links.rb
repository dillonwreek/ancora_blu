class CreateSharedLinks < ActiveRecord::Migration[7.0]
  def change
    create_table :shared_links do |t|
      t.text :file_ids
      t.string :owner

      t.timestamps
    end
  end
end
