class BiscaFile < ApplicationRecord
    mount_uploader :file, BiscaFileUploader
    attribute :id, :integer, default: nil
    FILE_TYPES = ["Songs", "Movies", "Images", "Various"]
end
