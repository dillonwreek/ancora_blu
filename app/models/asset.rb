class Asset < ApplicationRecord
  has_one_attached :file
    enum file_type: {
        songs: "Songs",
        movies: "Movies",
        images: "Images",
        various: "Various"
      }
      # Define the file_url attribute
  def file_url
    Rails.root.join("app", "media", "#{id}_#{filename}")
  end

  # Set the file_url attribute before saving
  before_save :set_file_url

  private

  def set_file_url
    self.file_url = file_url
  end
end
