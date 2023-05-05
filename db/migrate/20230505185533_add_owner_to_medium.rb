class AddOwnerToMedium < ActiveRecord::Migration[7.0]
  def change
    add_column :media, :owner, :string, default: "public"
  end
end
