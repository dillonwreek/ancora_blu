class Playlist < ApplicationRecord
  serialize :owners, Array
  belongs_to :user
  has_and_belongs_to_many :media
  validates :name, presence: true
end
