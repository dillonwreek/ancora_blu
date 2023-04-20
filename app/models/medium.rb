class Medium < ApplicationRecord
  mount_uploader :file, MediumUploader
  self.primary_key = "id"
  attribute :id, :integer, default: nil
  include ActiveModel::Dirty
  FILE_TYPES = ["Songs", "Movies", "Images", "Various"]
end
