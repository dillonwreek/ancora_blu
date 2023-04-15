class Asset < ApplicationRecord
    enum file_type: {
        songs: "Songs",
        movies: "Movies",
        images: "Images",
        various: "Various"
      }
end
