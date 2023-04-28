class Medium < ApplicationRecord
  mount_uploader :file, MediumUploader
  attribute :id, :integer, default: nil
  FILE_TYPES = ["Songs", "Movies", "Images", "Various"]
end
