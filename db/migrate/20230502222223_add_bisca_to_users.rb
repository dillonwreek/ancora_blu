class AddBiscaToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :bisca, :boolean
  end
end
