class Medium < ApplicationRecord
  serialize :owners, Array
  has_and_belongs_to_many :playlists
  mount_uploader :file, MediumUploader
  attribute :id, :integer, default: nil
end
