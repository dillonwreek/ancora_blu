class AddOpToSharedLinks < ActiveRecord::Migration[7.0]
  def change
    add_column :shared_links, :op, :string
  end
end
