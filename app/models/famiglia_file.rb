class FamigliaFile < ApplicationRecord
    mount_uploader :file, PrivateFileUploader
    attribute :id, :integer, default: nil
    FILE_TYPES = ["Songs", "Movies", "Images", "Various"]
end
