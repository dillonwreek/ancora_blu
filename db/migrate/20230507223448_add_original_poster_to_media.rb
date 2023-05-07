class AddOriginalPosterToMedia < ActiveRecord::Migration[7.0]
  def change
    add_column :media, :original_poster, :string
  end
end
