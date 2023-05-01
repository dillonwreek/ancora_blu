class AddFamigliaToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :famiglia, :boolean
  end
end
