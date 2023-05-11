class SharedFile < ApplicationRecord
    serialize :file_ids, Array
end
