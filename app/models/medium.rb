class Medium < ApplicationRecord
    self.primary_key = "id"
    attribute :id, :integer, default: nil
    mount_uploader :file, MediumUploader
    include ActiveModel::Dirty
    FILE_TYPES = ["Songs", "Movies", "Images", "Various"]
  end
  