class AddFileUrlToAsset < ActiveRecord::Migration[7.0]
  def change
    add_column :assets, :file_url, :string
  end
end
