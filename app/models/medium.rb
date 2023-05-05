class Medium < ApplicationRecord
  has_and_belongs_to_many :playlists
  mount_uploader :file, MediumUploader
  attribute :id, :integer, default: nil
  FILE_TYPES = ["Songs", "Movies", "Images", "Various"]
end
