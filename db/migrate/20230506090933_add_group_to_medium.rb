class AddGroupToMedium < ActiveRecord::Migration[7.0]
  def change
    add_column :media, :group, :string, default: "public"
  end
end
