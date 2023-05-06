class UpdateGroupForExistingMedia < ActiveRecord::Migration[7.0]
  def up
    Medium.where(owner: 'public').update_all(group: "public")
  end
end
