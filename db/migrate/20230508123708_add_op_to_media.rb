class AddOpToMedia < ActiveRecord::Migration[7.0]
  def change
    add_column :media, :op, :string
  end
end
