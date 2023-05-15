class SharedLink < ApplicationRecord
    serialize :file_ids, Array
end
