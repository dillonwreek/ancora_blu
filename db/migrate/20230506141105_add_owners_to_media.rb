class AddOwnersToMedia < ActiveRecord::Migration[7.0]
  def change
    add_column :media, :owners, :text, default: [].to_yaml
  end
end
