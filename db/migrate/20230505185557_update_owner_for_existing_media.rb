class UpdateOwnerForExistingMedia < ActiveRecord::Migration[7.0]
  def up
    Medium.where(owner: nil).update_all(owner: "public")
  end
end
