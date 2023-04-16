class UpdateFileUrlsInAsset < ActiveRecord::Migration[6.1]
  def up
    Asset.find_each do |asset|
      asset.update!(file_url: Rails.root.join("app", "media", "#{asset.id}_#{asset.filename}"))
    end
  end

  def down
    Asset.update_all(file_url: nil)
  end
end
