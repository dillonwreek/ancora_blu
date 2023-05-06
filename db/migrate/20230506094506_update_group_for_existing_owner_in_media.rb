class UpdateGroupForExistingOwnerInMedia < ActiveRecord::Migration[7.0]
  def change
    Medium.where(owner: 'dillonwreek@gmail.com').update_all(group: "private")
  end
end
