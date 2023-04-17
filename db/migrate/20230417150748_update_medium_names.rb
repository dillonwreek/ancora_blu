class UpdateMediumNames < ActiveRecord::Migration[6.1]
  def change
    Medium.find_each do |medium|
      if medium.file_type == 'various'
        medium.update(name: medium.file.filename)
      else
        medium.update(name: medium.file.file.basename)
      end
    end
  end
end
